# Supabase (It Depends)

Staging project: **it-depends-staging** (`eu-central-1`).

## Migrations

SQL lives in `migrations/`. Apply via Supabase MCP/CLI or Dashboard SQL — keep this folder the source of truth.

- `20261201123400_v0_content.sql` — topics / dilemmas / practices + translations, RLS enabled (no public policies yet).

## RLS decision

Until product APIs expose published content, **no** `anon`/`authenticated` policies. Nest uses **service_role** server-side. Public read policies (published rows only) come with content-serving features.
