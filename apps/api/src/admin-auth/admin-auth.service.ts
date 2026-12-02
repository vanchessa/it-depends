import {
  Injectable,
  ServiceUnavailableException,
  UnauthorizedException,
  HttpException,
} from '@nestjs/common';
import {
  issueSession,
  readSession,
  readSessionConfig,
  sameSecret,
} from './admin-session';

const FAILURE_LIMIT = 8;
const LOCK_MS = 15 * 60 * 1000;

type FailureBucket = {
  failures: number;
  blockedUntil: number;
};

@Injectable()
export class AdminAuthService {
  private readonly failures = new Map<string, FailureBucket>();

  login(body: unknown, ip: string, now = Date.now()) {
    const config = readSessionConfig();
    if (!config) {
      throw new ServiceUnavailableException('Sign-in is not available.');
    }

    const key = ip || 'unknown';
    const bucket = this.failures.get(key);
    if (bucket && bucket.blockedUntil > now) {
      throw new HttpException('Too many attempts. Try again later.', 429);
    }

    const login = readField(body, 'login');
    const password = readField(body, 'password');
    const credentialsMatch =
      login.length <= 200 &&
      password.length <= 200 &&
      sameSecret(login, config.login) &&
      sameSecret(password, config.password);

    if (!credentialsMatch) {
      this.recordFailure(key, now);
      const locked = this.failures.get(key);
      if (locked && locked.blockedUntil > now) {
        throw new HttpException('Too many attempts. Try again later.', 429);
      }
      throw new UnauthorizedException('Invalid login or password.');
    }

    this.failures.delete(key);
    const token = issueSession(config, now);
    const session = readSession(token, config.secret, now);
    return {
      token,
      login: config.login,
      expiresAt: new Date((session?.exp ?? 0) * 1000).toISOString(),
    };
  }

  private recordFailure(ip: string, now: number) {
    const current = this.failures.get(ip) ?? { failures: 0, blockedUntil: 0 };
    const failures = current.failures + 1;
    this.failures.set(ip, {
      failures,
      blockedUntil: failures >= FAILURE_LIMIT ? now + LOCK_MS : 0,
    });
  }
}

function readField(body: unknown, key: 'login' | 'password'): string {
  if (!body || typeof body !== 'object' || !(key in body)) {
    return '';
  }
  const value = (body as Record<string, unknown>)[key];
  return typeof value === 'string' ? value : '';
}
