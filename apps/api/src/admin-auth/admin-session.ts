import { createHash, createHmac, timingSafeEqual } from 'crypto';

const SESSION_TTL_SECONDS = 12 * 60 * 60;

export type SessionConfig = {
  login: string;
  password: string;
  secret: string;
};

export type AdminSession = {
  login: string;
  exp: number;
};

export function readSessionConfig(
  env: NodeJS.ProcessEnv = process.env,
): SessionConfig | null {
  const login = env.ADMIN_LOGIN?.trim() ?? '';
  const password = env.ADMIN_PASSWORD ?? '';
  const secret = env.ADMIN_SESSION_SECRET ?? '';
  if (!login || !password || secret.length < 32) {
    return null;
  }
  return { login, password, secret };
}

export function sameSecret(left: string, right: string): boolean {
  const a = createHash('sha256').update(left).digest();
  const b = createHash('sha256').update(right).digest();
  return timingSafeEqual(a, b);
}

export function issueSession(config: SessionConfig, now = Date.now()): string {
  const payload = Buffer.from(
    JSON.stringify({
      sub: config.login,
      exp: Math.floor(now / 1000) + SESSION_TTL_SECONDS,
    }),
  ).toString('base64url');
  const signature = createHmac('sha256', config.secret)
    .update(payload)
    .digest('base64url');
  return `${payload}.${signature}`;
}

export function readSession(
  token: string,
  secret: string,
  now = Date.now(),
): AdminSession | null {
  const parts = token.split('.');
  if (parts.length !== 2) {
    return null;
  }
  const [payload, signature] = parts;
  if (!payload || !signature) {
    return null;
  }
  const expected = createHmac('sha256', secret)
    .update(payload)
    .digest('base64url');
  const actualBuffer = Buffer.from(signature);
  const expectedBuffer = Buffer.from(expected);
  if (
    actualBuffer.length !== expectedBuffer.length ||
    !timingSafeEqual(actualBuffer, expectedBuffer)
  ) {
    return null;
  }

  try {
    const body = JSON.parse(
      Buffer.from(payload, 'base64url').toString('utf8'),
    ) as { sub?: unknown; exp?: unknown };
    if (typeof body.sub !== 'string' || typeof body.exp !== 'number') {
      return null;
    }
    if (body.exp * 1000 <= now) {
      return null;
    }
    return { login: body.sub, exp: body.exp };
  } catch {
    return null;
  }
}
