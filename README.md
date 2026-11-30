# It Depends / Дилеми BA

Monorepo for **It Depends** (UA: **Дилеми BA**) — a short interactive dilemma app for IT business analysts, guided by Doc («Док»).

Scaffold only: layout, hello/health endpoints, no product features yet.

## Layout

| Path | Stack | Role |
| --- | --- | --- |
| `apps/ios` | Swift + SwiftUI | iOS client (source skeleton; open/generate Xcode project on macOS) |
| `apps/api` | NestJS + TypeScript | Backend API (Render-ready: `0.0.0.0:$PORT`) |
| `apps/share` | Next.js | Public share pages (Render-ready: `0.0.0.0:$PORT`) |

JS packages use **pnpm workspaces** (`apps/api`, `apps/share`). iOS is outside the Node workspace.

## Prerequisites

- Node.js 20+ and [pnpm](https://pnpm.io) 10+
- For iOS: macOS + Xcode 16+ (not available on Linux)

```bash
pnpm install
```

## Run locally

### API (NestJS)

```bash
pnpm dev:api
# → http://localhost:3000
# GET /        → { "message": "It Depends API" }
# GET /health  → { "status": "ok" }
```

### Share (Next.js)

```bash
pnpm dev:share
# → http://localhost:3001 (or $PORT)
```

### iOS

See [`apps/ios/README.md`](apps/ios/README.md). Sources live under `apps/ios/ItDepends/`; create or open an Xcode project on a Mac.

## Deploy notes (Render)

- Bind HTTP to **`0.0.0.0`** and honor **`$PORT`** (already set in Nest `main.ts` and Next `start` / `dev` scripts).
- Filesystem is ephemeral — do not rely on local disk for durable data.
- Do not commit secrets; use Render env vars / secret groups.

## Secrets

Never put API keys, tokens, or `.env` files with real values in this repo. Use `.env.example` only for non-secret placeholders when needed.
