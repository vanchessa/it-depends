const SESSION_KEY = "it-depends-admin-session";

export type AdminIdentity = {
  login: string;
  fullName: string;
  email: string;
};

export function readToken(): string | null {
  try {
    return sessionStorage.getItem(SESSION_KEY);
  } catch {
    return null;
  }
}

export function writeSession(token: string) {
  sessionStorage.setItem(SESSION_KEY, token);
}

export function clearSession() {
  try {
    sessionStorage.removeItem(SESSION_KEY);
  } catch {
    // Storage can be unavailable in a private window.
  }
}

export function sessionIdentity(): AdminIdentity | null {
  const login = loginFromToken(readToken());
  if (!login) {
    return null;
  }
  return { login, fullName: login, email: login };
}

function loginFromToken(token: string | null): string | null {
  const payload = token?.split(".")[0];
  if (!payload) {
    return null;
  }
  try {
    const json = atob(payload.replace(/-/g, "+").replace(/_/g, "/"));
    const body = JSON.parse(json) as { sub?: unknown; exp?: unknown };
    if (typeof body.sub !== "string" || typeof body.exp !== "number") {
      return null;
    }
    if (body.exp * 1000 <= Date.now()) {
      return null;
    }
    return body.sub;
  } catch {
    return null;
  }
}
