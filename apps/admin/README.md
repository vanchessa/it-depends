# It Depends Admin

Next.js admin UI for content (topics / dilemmas / practices). Hosted on **Vercel**; talks to Nest API on Render.

## Local

```bash
pnpm install   # from repo root
pnpm dev:admin
# → http://localhost:3002
```

Copy `.env.example` → `.env.local`.

## Vercel

- Project root directory: `apps/admin`
- Install from monorepo root (workspace)
- Env: `NEXT_PUBLIC_API_BASE_URL`, optional Supabase publishable keys
