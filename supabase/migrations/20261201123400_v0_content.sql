-- v0 content model: topic · dilemma · practice (+ i18n, status, BA audience)
-- RLS on; no anon/authenticated policies yet — API will use service_role until public read policies land.

create type public.content_status as enum ('draft', 'published', 'archived');
create type public.app_locale as enum ('uk', 'en');
create type public.audience_role as enum ('ba');

create table public.topics (
  id uuid primary key default gen_random_uuid(),
  slug text not null,
  status public.content_status not null default 'draft',
  audience_role public.audience_role not null default 'ba',
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint topics_slug_unique unique (slug)
);

create table public.topic_translations (
  topic_id uuid not null references public.topics (id) on delete cascade,
  locale public.app_locale not null,
  title text not null,
  summary text,
  primary key (topic_id, locale)
);

create table public.dilemmas (
  id uuid primary key default gen_random_uuid(),
  topic_id uuid not null references public.topics (id) on delete cascade,
  slug text not null,
  status public.content_status not null default 'draft',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint dilemmas_slug_unique unique (slug)
);

create index dilemmas_topic_id_idx on public.dilemmas (topic_id);

create table public.dilemma_translations (
  dilemma_id uuid not null references public.dilemmas (id) on delete cascade,
  locale public.app_locale not null,
  title text not null,
  situation text not null default '',
  choice_a text not null default '',
  choice_b text not null default '',
  debrief text not null default '',
  primary key (dilemma_id, locale)
);

create table public.practices (
  id uuid primary key default gen_random_uuid(),
  topic_id uuid not null references public.topics (id) on delete cascade,
  slug text not null,
  status public.content_status not null default 'draft',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint practices_slug_unique unique (slug)
);

create index practices_topic_id_idx on public.practices (topic_id);

create table public.practice_translations (
  practice_id uuid not null references public.practices (id) on delete cascade,
  locale public.app_locale not null,
  title text not null,
  body text not null default '',
  primary key (practice_id, locale)
);

alter table public.dilemmas
  add column recommended_practice_id uuid references public.practices (id) on delete set null;

create index dilemmas_recommended_practice_id_idx on public.dilemmas (recommended_practice_id);

alter table public.topics enable row level security;
alter table public.topic_translations enable row level security;
alter table public.dilemmas enable row level security;
alter table public.dilemma_translations enable row level security;
alter table public.practices enable row level security;
alter table public.practice_translations enable row level security;

comment on table public.topics is 'Content topics; audience_role fixed to BA for MVP.';
comment on column public.dilemmas.recommended_practice_id is 'Optional practice suggested after debrief.';
