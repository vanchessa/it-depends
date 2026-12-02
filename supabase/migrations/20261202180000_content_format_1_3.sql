-- Content format 1.3. Adds the fields the dilemma and theory requirements
-- name, without removing the v0 columns the admin list already reads.
-- A draft may still omit recommended_practice_id. Publishing checks that later.

create type public.translation_status as enum (
  'ai_generated',
  'reviewed',
  'published',
  'outdated'
);

create table public.categories (
  id uuid primary key default gen_random_uuid(),
  key text not null unique,
  sort_order integer not null default 0,
  created_at timestamptz not null default now()
);

create table public.category_translations (
  category_id uuid not null references public.categories (id) on delete cascade,
  locale public.app_locale not null,
  name text not null,
  primary key (category_id, locale)
);

alter table public.topics
  add column category_id uuid references public.categories (id),
  add column bridge_dilemma_id uuid references public.dilemmas (id) on delete set null,
  add column read_time_min integer not null default 3,
  add column read_time_overridden boolean not null default false,
  add column revision integer not null default 1,
  add column publish_at timestamptz,
  add column published_at timestamptz,
  add column archived_at timestamptz,
  add column archive_reason text,
  add column internal_note text,
  add column ai_meta jsonb,
  add column import_batch_id uuid,
  add column comments_enabled boolean not null default true,
  add column slug_aliases text[] not null default '{}';

alter table public.topic_translations
  add column teaser text,
  add column translation_status public.translation_status not null default 'ai_generated',
  add column reviewed_by text,
  add column reviewed_at timestamptz,
  add column source_revision integer,
  add column story jsonb not null default '{"paragraphs":[],"punchline":""}',
  add column guide jsonb not null default '{"what":"","helps_when":"","not_when":"","mistakes":"","patterns":[]}',
  add column example jsonb,
  add column bridge_text text;

create table public.topic_poll_questions (
  id uuid primary key default gen_random_uuid(),
  topic_id uuid not null references public.topics (id) on delete cascade,
  sort_order integer not null default 0
);

create table public.topic_poll_question_translations (
  question_id uuid not null references public.topic_poll_questions (id) on delete cascade,
  locale public.app_locale not null,
  prompt text not null,
  comment text not null default '',
  primary key (question_id, locale)
);

create table public.topic_poll_options (
  id uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.topic_poll_questions (id) on delete cascade,
  option_key text not null,
  sort_order integer not null default 0,
  unique (question_id, option_key)
);

create table public.topic_poll_option_translations (
  option_id uuid not null references public.topic_poll_options (id) on delete cascade,
  locale public.app_locale not null,
  label text not null,
  primary key (option_id, locale)
);

create table public.topic_poll_answers (
  id uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.topic_poll_questions (id) on delete cascade,
  option_id uuid not null references public.topic_poll_options (id),
  user_id uuid,
  device_id uuid,
  created_at timestamptz not null default now(),
  constraint topic_poll_answers_actor check (
    (user_id is not null and device_id is null)
    or (user_id is null and device_id is not null)
  )
);

create unique index topic_poll_answers_user_idx
  on public.topic_poll_answers (user_id, question_id)
  where user_id is not null;

create unique index topic_poll_answers_device_idx
  on public.topic_poll_answers (device_id, question_id)
  where device_id is not null;

create table public.topic_poll_counts (
  question_id uuid primary key references public.topic_poll_questions (id) on delete cascade,
  counts jsonb not null default '{}'
);

create table public.progress (
  id uuid primary key default gen_random_uuid(),
  topic_id uuid not null references public.topics (id) on delete cascade,
  user_id uuid,
  device_id uuid,
  read_at timestamptz not null default now(),
  constraint progress_actor check (
    (user_id is not null and device_id is null)
    or (user_id is null and device_id is not null)
  )
);

create unique index progress_user_idx
  on public.progress (user_id, topic_id)
  where user_id is not null;

create unique index progress_device_idx
  on public.progress (device_id, topic_id)
  where device_id is not null;

alter table public.practices
  add column revision integer not null default 1,
  add column publish_at timestamptz,
  add column published_at timestamptz,
  add column archived_at timestamptz,
  add column archive_reason text,
  add column internal_note text,
  add column ai_meta jsonb,
  add column import_batch_id uuid,
  add column effort text,
  add column slug_aliases text[] not null default '{}';

alter table public.practice_translations
  add column translation_status public.translation_status not null default 'ai_generated',
  add column reviewed_by text,
  add column reviewed_at timestamptz,
  add column source_revision integer,
  add column pitch text;

alter table public.dilemmas
  add column sort_order integer not null default 0,
  add column context_shown text[] not null default '{}',
  add column revision integer not null default 1,
  add column publish_at timestamptz,
  add column published_at timestamptz,
  add column archived_at timestamptz,
  add column archive_reason text,
  add column internal_note text,
  add column ai_meta jsonb,
  add column import_batch_id uuid,
  add column comments_enabled boolean not null default true,
  add column slug_aliases text[] not null default '{}';

alter table public.dilemma_translations
  add column question text not null default '',
  add column situation_paragraphs jsonb not null default '[]',
  add column depends_on text,
  add column context_hint text,
  add column story jsonb not null default '{"paragraphs":[],"punchline":""}',
  add column practice_pitch text,
  add column bridge_text text,
  add column share_question text,
  add column og_image_url text,
  add column og_image_override text,
  add column translation_status public.translation_status not null default 'ai_generated',
  add column reviewed_by text,
  add column reviewed_at timestamptz,
  add column source_revision integer;

update public.dilemma_translations
set situation_paragraphs = case
  when situation = '' then '[]'::jsonb
  else jsonb_build_array(situation)
end
where situation_paragraphs = '[]'::jsonb;

create table public.dilemma_options (
  dilemma_id uuid not null references public.dilemmas (id) on delete cascade,
  option_key text not null check (option_key in ('a', 'b')),
  primary key (dilemma_id, option_key)
);

create table public.dilemma_option_translations (
  dilemma_id uuid not null,
  option_key text not null,
  locale public.app_locale not null,
  label text not null default '',
  cost text not null default '',
  short_label text not null default '',
  reaction text not null default '',
  behind text not null default '',
  primary key (dilemma_id, option_key, locale),
  foreign key (dilemma_id, option_key)
    references public.dilemma_options (dilemma_id, option_key) on delete cascade
);

insert into public.dilemma_options (dilemma_id, option_key)
select id, option_key
from public.dilemmas
cross join (values ('a'), ('b')) as keys (option_key);

insert into public.dilemma_option_translations (
  dilemma_id, option_key, locale, label
)
select dilemma_id, 'a', locale, choice_a
from public.dilemma_translations
union all
select dilemma_id, 'b', locale, choice_b
from public.dilemma_translations;

create table public.dilemma_votes (
  id uuid primary key default gen_random_uuid(),
  dilemma_id uuid not null references public.dilemmas (id) on delete cascade,
  option_id text not null check (option_id in ('a', 'b')),
  user_id uuid,
  device_id uuid,
  source text not null default 'app',
  created_at timestamptz not null default now(),
  constraint dilemma_votes_actor check (
    (user_id is not null and device_id is null)
    or (user_id is null and device_id is not null)
  ),
  foreign key (dilemma_id, option_id)
    references public.dilemma_options (dilemma_id, option_key)
);

create unique index dilemma_votes_user_idx
  on public.dilemma_votes (user_id, dilemma_id)
  where user_id is not null;

create unique index dilemma_votes_device_idx
  on public.dilemma_votes (device_id, dilemma_id)
  where device_id is not null;

create table public.dilemma_vote_counts (
  dilemma_id uuid primary key references public.dilemmas (id) on delete cascade,
  a integer not null default 0,
  b integer not null default 0
);

create table public.dilemma_web_votes (
  id uuid primary key default gen_random_uuid(),
  dilemma_id uuid not null references public.dilemmas (id) on delete cascade,
  option_id text not null check (option_id in ('a', 'b')),
  lang public.app_locale not null,
  utm_source text,
  utm_medium text,
  utm_campaign text,
  created_at timestamptz not null default now()
);

create table public.dilemma_of_day (
  date date primary key,
  dilemma_id uuid not null references public.dilemmas (id),
  created_at timestamptz not null default now()
);

create table public.app_settings (
  key text primary key,
  value jsonb not null
);

insert into public.app_settings (key, value)
values ('vote_threshold', '10'::jsonb), ('skew_alert', '85'::jsonb);

create or replace function public.record_dilemma_vote()
returns trigger
language plpgsql
as $$
begin
  insert into public.dilemma_vote_counts (dilemma_id, a, b)
  values (
    new.dilemma_id,
    case when new.option_id = 'a' then 1 else 0 end,
    case when new.option_id = 'b' then 1 else 0 end
  )
  on conflict (dilemma_id) do update
  set
    a = public.dilemma_vote_counts.a + excluded.a,
    b = public.dilemma_vote_counts.b + excluded.b;
  return new;
end;
$$;

create trigger dilemma_votes_count
  after insert on public.dilemma_votes
  for each row
  execute function public.record_dilemma_vote();

create or replace function public.keep_published_slug()
returns trigger
language plpgsql
as $$
begin
  if old.status = 'published' and new.slug is distinct from old.slug then
    raise exception 'slug is immutable after publish';
  end if;
  if new.slug is distinct from old.slug then
    new.slug_aliases = (
      select coalesce(array_agg(distinct alias), '{}')
      from unnest(old.slug_aliases || old.slug) as alias
      where alias is not null and alias <> new.slug
    );
  end if;
  if new.status = 'published' and old.status is distinct from 'published' and new.published_at is null then
    new.published_at = now();
  end if;
  if new.status = 'archived' and old.status is distinct from 'archived' and new.archived_at is null then
    new.archived_at = now();
  end if;
  new.revision = old.revision + 1;
  return new;
end;
$$;

create trigger topics_keep_slug
  before update on public.topics
  for each row
  execute function public.keep_published_slug();

create trigger dilemmas_keep_slug
  before update on public.dilemmas
  for each row
  execute function public.keep_published_slug();

create trigger practices_keep_slug
  before update on public.practices
  for each row
  execute function public.keep_published_slug();

alter table public.categories enable row level security;
alter table public.category_translations enable row level security;
alter table public.topic_poll_questions enable row level security;
alter table public.topic_poll_question_translations enable row level security;
alter table public.topic_poll_options enable row level security;
alter table public.topic_poll_option_translations enable row level security;
alter table public.topic_poll_answers enable row level security;
alter table public.topic_poll_counts enable row level security;
alter table public.progress enable row level security;
alter table public.dilemma_options enable row level security;
alter table public.dilemma_option_translations enable row level security;
alter table public.dilemma_votes enable row level security;
alter table public.dilemma_vote_counts enable row level security;
alter table public.dilemma_web_votes enable row level security;
alter table public.dilemma_of_day enable row level security;
alter table public.app_settings enable row level security;
