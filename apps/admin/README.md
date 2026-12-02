# It Depends Admin

Refine + Vite + shadcn admin for content. Hosted on **Vercel**. Talks to the Nest API on Render. Does not call Supabase from the browser except for auth, which is not wired yet.

## Local

```bash
pnpm install   # from repo root
pnpm dev:admin
# → http://localhost:3002
```

Copy `.env.example` → `.env.local`.

## Vercel

- Project root directory: `apps/admin`
- Install and build commands are in `vercel.json` (pnpm from the monorepo root)
- Env: `VITE_API_BASE_URL`, and later `VITE_SUPABASE_URL` plus `VITE_SUPABASE_ANON_KEY`
