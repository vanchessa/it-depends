import type { AuthProvider } from "@refinedev/core";
import { API_URL } from "./constants";
import {
  clearSession,
  readToken,
  sessionIdentity,
  writeSession,
} from "./session";

export const authProvider: AuthProvider = {
  login: async ({ login, password }) => {
    try {
      const response = await fetch(`${API_URL}/admin/session`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ login, password }),
      });
      if (!response.ok) {
        return {
          success: false,
          error: {
            name: "Login",
            message: await errorMessage(response),
          },
        };
      }
      const body = (await response.json()) as { token?: unknown };
      if (typeof body.token !== "string" || !body.token) {
        return {
          success: false,
          error: { name: "Login", message: "Sign-in is not available." },
        };
      }
      writeSession(body.token);
      return { success: true, redirectTo: "/users" };
    } catch {
      return {
        success: false,
        error: {
          name: "Login",
          message: "Can't reach the API. Try again in a moment.",
        },
      };
    }
  },
  logout: async () => {
    clearSession();
    return { success: true, redirectTo: "/login" };
  },
  check: async () => {
    const token = readToken();
    if (!token || !sessionIdentity()) {
      clearSession();
      return { authenticated: false, redirectTo: "/login" };
    }
    try {
      const response = await fetch(`${API_URL}/admin/session`, {
        headers: { Authorization: `Bearer ${token}` },
      });
      if (response.status === 401 || response.status === 503) {
        clearSession();
        return { authenticated: false, redirectTo: "/login" };
      }
      return { authenticated: true };
    } catch {
      return { authenticated: true };
    }
  },
  onError: async (error) => {
    const status = error?.statusCode ?? error?.status;
    if (status === 401) {
      return { logout: true, redirectTo: "/login" };
    }
    return { error };
  },
  getIdentity: async () => sessionIdentity(),
};

async function errorMessage(response: Response): Promise<string> {
  try {
    const body: unknown = await response.json();
    if (
      body &&
      typeof body === "object" &&
      "message" in body &&
      typeof body.message === "string"
    ) {
      return body.message;
    }
  } catch {
    // The API sometimes answers without JSON.
  }
  if (response.status === 429) {
    return "Too many attempts. Try again later.";
  }
  if (response.status === 503) {
    return "Sign-in is not available.";
  }
  return "Invalid login or password.";
}
