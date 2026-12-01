# It Depends — share + admin (Next.js)

Public share pages and a staging admin stub in one Next app.

## Routes

| Path | Role |
| --- | --- |
| `/` | Landing scaffold |
| `/d/[slug]` | Public dilemma share (stub) |
| `/admin` | Admin shell (stub) |

## Local

```bash
pnpm install   # from repo root
pnpm dev:share
# → http://localhost:3001
```

Copy `.env.example` → `.env.local` for API / Supabase placeholders.

## Deploy

Render web service (see root `render.yaml`): binds `0.0.0.0:$PORT`.
