import { useState, type FormEvent } from "react";
import { useIsAuthenticated, useLogin } from "@refinedev/core";
import { Navigate, useSearchParams } from "react-router";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";

export function LoginPage() {
  const [params] = useSearchParams();
  const next = params.get("to");
  const { data, isLoading } = useIsAuthenticated();
  const { mutate: login, isPending } = useLogin();
  const [error, setError] = useState<string | null>(null);

  if (next && !isSafeNext(next)) {
    return <Navigate to="/login" replace />;
  }
  if (!isLoading && data?.authenticated) {
    return <Navigate to={next && isSafeNext(next) ? next : "/users"} replace />;
  }

  function onSubmit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    const form = new FormData(event.currentTarget);
    const loginName = String(form.get("login") ?? "");
    const password = String(form.get("password") ?? "");
    setError(null);
    login(
      { login: loginName, password },
      {
        onSuccess: (result) => {
          if (!result.success) {
            setError(result.error?.message ?? "Invalid login or password.");
          }
        },
      },
    );
  }

  return (
    <div className="flex min-h-svh items-center justify-center bg-background px-4">
      <form
        className="flex w-full max-w-sm flex-col gap-5 rounded-lg border border-border bg-card px-6 py-7"
        onSubmit={onSubmit}
      >
        <div className="flex flex-col gap-2">
          <h1 className="text-2xl font-semibold tracking-tight">Sign in</h1>
          <p className="text-sm text-muted-foreground">
            Admin access for It Depends.
          </p>
        </div>
        <div className="flex flex-col gap-2">
          <Label htmlFor="login">Login</Label>
          <Input
            id="login"
            name="login"
            autoComplete="username"
            autoFocus
            required
          />
        </div>
        <div className="flex flex-col gap-2">
          <Label htmlFor="password">Password</Label>
          <Input
            id="password"
            name="password"
            type="password"
            autoComplete="current-password"
            required
          />
        </div>
        {error ? (
          <p className="text-sm text-destructive" role="alert">
            {error}
          </p>
        ) : null}
        <Button type="submit" disabled={isPending}>
          {isPending ? "Signing in…" : "Sign in"}
        </Button>
      </form>
    </div>
  );
}

function isSafeNext(value: string) {
  return (
    value.startsWith("/") &&
    !value.startsWith("//") &&
    !value.startsWith("/\\") &&
    !value.startsWith("/login") &&
    !value.includes("://") &&
    !value.includes("\\")
  );
}
