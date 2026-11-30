# It Depends API

Minimal NestJS + TypeScript service for **It Depends / Дилеми BA**.

## Local

```bash
# from repo root
pnpm --filter api start:dev
```

Default: `http://localhost:3000`

- `GET /` — hello
- `GET /health` — health check

## Render

Binds to `0.0.0.0:$PORT`. Suggested start command: `node dist/main` after `pnpm --filter api build`.
