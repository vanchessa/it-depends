import { HttpException, UnauthorizedException } from '@nestjs/common';
import { AdminAuthService } from './admin-auth.service';
import { issueSession, readSession, readSessionConfig } from './admin-session';

const env = {
  ADMIN_LOGIN: 'ivan',
  ADMIN_PASSWORD: 'correct-horse',
  ADMIN_SESSION_SECRET: 'test-secret-that-is-at-least-32-chars',
};

describe('admin session', () => {
  const original = process.env;

  beforeEach(() => {
    process.env = { ...original, ...env };
  });

  afterAll(() => {
    process.env = original;
  });

  it('rejects a session secret that is too short', () => {
    expect(
      readSessionConfig({
        ...env,
        ADMIN_SESSION_SECRET: 'short',
      }),
    ).toBeNull();
  });

  it('accepts a signed token and rejects a changed one', () => {
    const config = readSessionConfig();
    expect(config).not.toBeNull();
    const now = Date.parse('2026-12-02T12:00:00Z');
    const token = issueSession(config!, now);
    expect(readSession(token, config!.secret, now)?.login).toBe('ivan');

    const [payload, signature] = token.split('.');
    const flipped = `${payload}.${signature.slice(0, -1)}${signature.endsWith('a') ? 'b' : 'a'}`;
    expect(readSession(flipped, config!.secret, now)).toBeNull();
    expect(
      readSession(token, config!.secret, now + 12 * 60 * 60 * 1000),
    ).toBeNull();
  });

  it('returns the same error for a wrong login and a wrong password', () => {
    const service = new AdminAuthService();
    const wrongLogin = () =>
      service.login({ login: 'nope', password: 'correct-horse' }, '10.0.0.1');
    const wrongPassword = () =>
      service.login({ login: 'ivan', password: 'nope' }, '10.0.0.2');

    expect(wrongLogin).toThrow(UnauthorizedException);
    expect(wrongPassword).toThrow(UnauthorizedException);
    expect(messageOf(wrongLogin)).toBe(messageOf(wrongPassword));
  });

  it('locks an address after repeated failures', () => {
    const service = new AdminAuthService();
    for (let attempt = 0; attempt < 7; attempt += 1) {
      expect(
        statusOf(() =>
          service.login({ login: 'ivan', password: 'nope' }, '10.0.0.8'),
        ),
      ).toBe(401);
    }
    expect(
      statusOf(() =>
        service.login({ login: 'ivan', password: 'nope' }, '10.0.0.8'),
      ),
    ).toBe(429);
    expect(
      statusOf(() =>
        service.login({ login: 'ivan', password: 'correct-horse' }, '10.0.0.8'),
      ),
    ).toBe(429);
    expect(
      service.login({ login: 'ivan', password: 'correct-horse' }, '10.0.0.9')
        .login,
    ).toBe('ivan');
  });
});

function statusOf(call: () => unknown): number {
  try {
    call();
  } catch (error) {
    return error instanceof HttpException ? error.getStatus() : 0;
  }
  return 200;
}

function messageOf(call: () => unknown): string {
  try {
    call();
  } catch (error) {
    return error instanceof HttpException ? error.message : '';
  }
  return '';
}
