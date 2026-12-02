# It Depends / Дилеми BA

Monorepo for **It Depends** (UA: **Дилеми BA**) — a short interactive dilemma app for IT business analysts, guided by Doc («Док»).

Scaffold only: layout, hello/health endpoints, no product features yet.

## Layout

| Path | Stack | Role |
| --- | --- | --- |
| `apps/ios` | Swift + SwiftUI | iOS client — open `apps/ios/ItDepends.xcodeproj` (display name It Depends, Bundle ID `com.itdepends.app`, iOS 17+) |
| `apps/api` | NestJS + TypeScript | Backend API (Render-ready: `0.0.0.0:$PORT`) |
| `apps/share` | Next.js | Public share pages (Render) |
| `apps/admin` | Vite + Refine + shadcn | Content admin UI (Vercel) |

JS packages use **pnpm workspaces** (`apps/api`, `apps/share`). iOS is outside the Node workspace.

## Prerequisites

- Node.js **20** (see [`.nvmrc`](.nvmrc); `nvm use` or equivalent)
- [pnpm](https://pnpm.io) **10+** (repo pins `packageManager` in root `package.json`)
- For iOS: macOS + Xcode 16+ (not available on Linux)

```bash
pnpm install
```

## Run locally

### API (NestJS)

```bash
pnpm dev:api
# → http://localhost:3000  (PORT default 3000; binds 0.0.0.0)
# GET /        → { "message": "It Depends API" }
# GET /health  → { "status": "ok" }
```

Build / production-style start:

```bash
pnpm build:api
pnpm start:api
```

### Share (Next.js)

```bash
pnpm dev:share
# → http://localhost:3001  (or $PORT; binds 0.0.0.0)
```

Build / production-style start:

```bash
pnpm build:share
pnpm start:share
```

### Admin (Vite + Refine → Vercel)

```bash
pnpm dev:admin
# → http://localhost:3002
```

See [`apps/admin/README.md`](apps/admin/README.md). Copy `apps/admin/.env.example` to `.env.local`.

### iOS

See [`apps/ios/README.md`](apps/ios/README.md). Sources live under `apps/ios/ItDepends/`; create or open an Xcode project on a Mac.

## Deploy notes (Render)

- Blueprint: root [`render.yaml`](render.yaml) — Project **It Depends** with **Dev** (active) + **Prod** (keep suspended). One Nest API; share on Render; **admin on Vercel** (`apps/admin`).
- Bind HTTP to **`0.0.0.0`** and honor **`$PORT`** (already set in Nest `main.ts` and Next `start` / `dev` scripts).
- Health: `GET /health` on API.
- Filesystem is ephemeral — durable data in Supabase (`supabase/migrations`).
- Do not commit secrets; use Render / Vercel / Supabase dashboards (see `.env.example` under `apps/api`, `apps/share`, `apps/admin`).

## Secrets

Never put API keys, tokens, or `.env` files with real values in this repo. Use `.env.example` only for non-secret placeholders when needed.
