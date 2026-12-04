import {
  BadRequestException,
  ConflictException,
  Injectable,
  NotFoundException,
  ServiceUnavailableException,
} from '@nestjs/common';
import { DatabaseService } from '../database/database.service';
import { isUuid } from './content-query';
import { chooseDilemmaOfDay, votePercents } from './dilemma-day';
import type { DayCandidate } from './dilemma-day';

const FORMAT_VERSION = '1.3';

type Locale = 'uk' | 'en';

type DilemmaRow = {
  id: string;
  slug: string;
  status: string;
  revision: number;
  sort_order: number;
  published_at: Date | null;
  context_shown: string[];
  title: string | null;
  situation_paragraphs: unknown;
  question: string | null;
  depends_on: string | null;
  context_hint: string | null;
  story: unknown;
  practice_pitch: string | null;
  practice_title: string | null;
  bridge_text: string | null;
  topic_id: string | null;
  topic_slug: string | null;
  topic_title: string | null;
  category_key: string | null;
  category_name: string | null;
  fallback: boolean;
  voted_option: string | null;
  voted_short_label?: string | null;
};

type OptionRow = {
  option_key: string;
  label: string | null;
  cost: string | null;
  short_label: string | null;
  reaction: string | null;
  behind: string | null;
};

@Injectable()
export class PublicContentService {
  constructor(private readonly database: DatabaseService) {}

  async listDilemmas(query: Record<string, unknown>) {
    const locale = localeOf(query.lang);
    const deviceId = optionalUuid(query.deviceId);
    const dayId = await this.dayId(query.date, false);
    const rows = await this.rows<DilemmaRow>(listSql, [locale, deviceId]);
    const more = rows.filter((row) => row.id !== dayId);
    return {
      formatVersion: FORMAT_VERSION,
      total: more.length,
      day: dayId ? await this.dilemmaById(dayId, locale, deviceId) : null,
      dilemmas: more.map((row) => ({
        id: row.id,
        slug: row.slug,
        title: row.title ?? '',
        category: row.category_name,
        votedShortLabel: row.voted_short_label,
        fallback: row.fallback,
      })),
    };
  }

  async dilemmaOfTheDay(query: Record<string, unknown>) {
    const id = await this.dayId(query.date, true);
    if (!id) {
      throw new NotFoundException('Record not found.');
    }
    const dilemma = await this.dilemmaById(
      id,
      localeOf(query.lang),
      optionalUuid(query.deviceId),
    );
    return { ...dilemma, isDay: true };
  }

  async dilemma(slug: string, query: Record<string, unknown>) {
    const locale = localeOf(query.lang);
    const deviceId = optionalUuid(query.deviceId);
    const found = await this.findBySlug(slug);
    if (!found || found.status === 'draft') {
      throw new NotFoundException('Record not found.');
    }
    if (found.status === 'archived') {
      const vote = await this.voteFor(found.id, deviceId);
      if (!vote) {
        throw new NotFoundException({
          message: 'Record not found.',
          code: 'removed',
        });
      }
    }
    return this.dilemmaById(found.id, locale, deviceId);
  }

  async vote(slug: string, body: Record<string, unknown>) {
    const deviceId = requiredUuid(body.deviceId);
    const optionId = optionOf(body.optionId);
    const found = await this.findBySlug(slug);
    if (!found || found.status !== 'published') {
      throw new NotFoundException('Record not found.');
    }

    try {
      await this.database.query(
        `insert into dilemma_votes (dilemma_id, option_id, device_id, source)
         values ($1, $2, $3, 'app')`,
        [found.id, optionId, deviceId],
      );
    } catch (error) {
      if (pgCode(error) === '23505') {
        throw new ConflictException('Choice made.');
      }
      this.rethrow(error);
    }

    return this.dilemmaById(found.id, localeOf(body.lang), deviceId);
  }

  async resetDayVote(body: Record<string, unknown>) {
    const deviceId = requiredUuid(body.deviceId);
    const id = await this.dayId(body.date, true);
    if (!id) {
      throw new NotFoundException('Record not found.');
    }
    await this.rows(
      `with removed as (
         delete from dilemma_votes
         where dilemma_id = $1 and device_id = $2
         returning option_id
       )
       update dilemma_vote_counts as counts
       set
         a = greatest(counts.a - case when removed.option_id = 'a' then 1 else 0 end, 0),
         b = greatest(counts.b - case when removed.option_id = 'b' then 1 else 0 end, 0)
       from removed
       where counts.dilemma_id = $1`,
      [id, deviceId],
    );
    return this.dilemmaById(id, localeOf(body.lang), deviceId);
  }

  async topic(idOrSlug: string, query: Record<string, unknown>) {
    const locale = localeOf(query.lang);
    const rows = await this.rows<TopicRow>(topicSql, [
      idOrSlug,
      isUuid(idOrSlug) ? idOrSlug : null,
      locale,
    ]);
    const row = rows[0];
    if (!row || row.status !== 'published') {
      throw new NotFoundException('Record not found.');
    }
    return {
      formatVersion: FORMAT_VERSION,
      id: row.id,
      slug: row.slug,
      revision: row.revision,
      readTimeMin: row.read_time_min,
      category: row.category_key
        ? { key: row.category_key, name: row.category_name }
        : null,
      title: row.title ?? '',
      teaser: row.teaser ?? '',
      story: row.story,
      guide: row.guide,
      fallback: row.fallback,
    };
  }

  private async dayId(
    value: unknown,
    required: boolean,
  ): Promise<string | null> {
    const date = dateOf(value, required);
    if (!date) {
      return null;
    }
    const today = await this.rows<{ id: string; eligible: boolean }>(
      `select d.id,
              (d.status <> 'archived'
                and (d.status = 'published'
                  or (d.publish_at is not null and d.publish_at::date <= $1::date))) as eligible
       from dilemma_of_day day
       join dilemmas d on d.id = day.dilemma_id
       where day.date = $1::date`,
      [date],
    );
    if (today[0]?.eligible) {
      return today[0].id;
    }

    const published = await this.rows<
      DayCandidate & { published_at: Date | null }
    >(
      `select id, sort_order as "order", published_at
       from dilemmas
       where status = 'published'`,
      [],
    );
    const used = await this.rows<{ dilemma_id: string }>(
      `select dilemma_id from dilemma_of_day where date <> $1::date`,
      [date],
    );
    const chosen = chooseDilemmaOfDay(
      null,
      published.map((row) => ({
        id: row.id,
        order: row.order,
        publishedAt: row.published_at?.toISOString() ?? null,
      })),
      new Set(used.map((row) => row.dilemma_id)),
    );
    if (!chosen) {
      return null;
    }
    if (today[0]) {
      await this.rows(
        `update dilemma_of_day set dilemma_id = $2 where date = $1::date`,
        [date, chosen],
      );
      return chosen;
    }
    await this.rows(
      `insert into dilemma_of_day (date, dilemma_id)
       values ($1::date, $2)
       on conflict (date) do nothing`,
      [date, chosen],
    );
    const stored = await this.rows<{ dilemma_id: string }>(
      `select dilemma_id from dilemma_of_day where date = $1::date`,
      [date],
    );
    return stored[0]?.dilemma_id ?? chosen;
  }

  private async dilemmaById(
    id: string,
    locale: Locale,
    deviceId: string | null,
  ) {
    const rows = await this.rows<DilemmaRow>(detailSql, [id, locale, deviceId]);
    const row = rows[0];
    if (!row) {
      throw new NotFoundException('Record not found.');
    }
    const options = await this.rows<OptionRow>(optionSql, [id, locale]);
    const voted =
      row.voted_option === 'a' || row.voted_option === 'b'
        ? row.voted_option
        : null;
    const base = {
      formatVersion: FORMAT_VERSION,
      id: row.id,
      slug: row.slug,
      revision: row.revision,
      isDay: false,
      fallback: row.fallback,
      category: row.category_name,
      contextShown: row.context_shown ?? [],
      title: row.title ?? '',
      situation: paragraphs(row.situation_paragraphs),
      question: row.question ?? '',
      topic: row.topic_id
        ? {
            id: row.topic_id,
            slug: row.topic_slug,
            title: row.topic_title ?? '',
          }
        : null,
      options: options.map((option) => ({
        id: option.option_key,
        label: option.label ?? '',
        cost: option.cost ?? '',
        shortLabel: option.short_label ?? '',
      })),
      votedOption: voted,
      results: voted ? await this.results(id, voted) : null,
      review: voted ? reviewOf(row, options, voted) : null,
    };
    return base;
  }

  private async results(id: string, voted: 'a' | 'b') {
    const counts = await this.rows<{ a: number; b: number }>(
      `select a, b from dilemma_vote_counts where dilemma_id = $1`,
      [id],
    );
    const threshold = await this.threshold();
    const a = counts[0]?.a ?? 0;
    const b = counts[0]?.b ?? 0;
    const total = a + b;
    const aboveThreshold = total >= threshold;
    const percents = aboveThreshold ? votePercents(a, b) : null;
    return {
      total,
      threshold,
      aboveThreshold,
      percents,
      sameAsYou: percents ? percents[voted] : null,
    };
  }

  private async threshold(): Promise<number> {
    const rows = await this.rows<{ value: number }>(
      `select value::text::int as value
       from app_settings
       where key = 'vote_threshold'`,
      [],
    );
    return rows[0]?.value ?? 10;
  }

  private async findBySlug(slug: string) {
    const rows = await this.rows<{ id: string; status: string }>(
      `select id, status
       from dilemmas
       where slug = $1 or $1 = any(slug_aliases)
       order by (slug = $1) desc
       limit 1`,
      [slug],
    );
    return rows[0] ?? null;
  }

  private async voteFor(dilemmaId: string, deviceId: string | null) {
    if (!deviceId) {
      return null;
    }
    const rows = await this.rows<{ option_id: string }>(
      `select option_id from dilemma_votes
       where dilemma_id = $1 and device_id = $2`,
      [dilemmaId, deviceId],
    );
    return rows[0] ?? null;
  }

  private async rows<T>(sql: string, params: unknown[]): Promise<T[]> {
    if (!this.database.configured) {
      throw new ServiceUnavailableException('Database is not configured.');
    }
    try {
      return await this.database.query<T & Record<string, unknown>>(
        sql,
        params,
      );
    } catch (error) {
      this.rethrow(error);
    }
  }

  private rethrow(error: unknown): never {
    if (error instanceof ServiceUnavailableException) {
      throw error;
    }
    if (!this.database.configured || pgCode(error) === undefined) {
      throw new ServiceUnavailableException(
        error instanceof Error && error.message === 'Database is not configured'
          ? 'Database is not configured.'
          : 'Database is unavailable.',
      );
    }
    throw new ServiceUnavailableException('Database is unavailable.');
  }
}

function reviewOf(row: DilemmaRow, options: OptionRow[], voted: 'a' | 'b') {
  const chosen = options.find((option) => option.option_key === voted);
  return {
    reaction: chosen?.reaction ?? '',
    dependsOn: row.depends_on,
    behind: options.map((option) => ({
      id: option.option_key,
      label: option.label ?? '',
      behind: option.behind ?? '',
      yours: option.option_key === voted,
    })),
    contextHint: row.context_hint,
    story: row.story,
    practicePitch: row.practice_pitch,
    practiceTitle: row.practice_title,
    bridgeText: row.bridge_text,
  };
}

function paragraphs(value: unknown): string[] {
  if (!Array.isArray(value)) {
    return [];
  }
  return value.filter((item): item is string => typeof item === 'string');
}

function localeOf(value: unknown): Locale {
  return value === 'en' ? 'en' : 'uk';
}

function dateOf(value: unknown, required: boolean): string | null {
  if (typeof value !== 'string' || value === '') {
    if (required) {
      throw new BadRequestException('date is required (YYYY-MM-DD).');
    }
    return null;
  }
  if (!/^\d{4}-\d{2}-\d{2}$/.test(value)) {
    throw new BadRequestException('date is required (YYYY-MM-DD).');
  }
  return value;
}

function optionalUuid(value: unknown): string | null {
  if (value === undefined || value === null || value === '') {
    return null;
  }
  if (typeof value !== 'string' || !isUuid(value)) {
    throw new BadRequestException('deviceId must be a UUID.');
  }
  return value;
}

function requiredUuid(value: unknown): string {
  const id = optionalUuid(value);
  if (!id) {
    throw new BadRequestException('deviceId must be a UUID.');
  }
  return id;
}

function optionOf(value: unknown): 'a' | 'b' {
  if (value === 'a' || value === 'b') {
    return value;
  }
  throw new BadRequestException('optionId must be a or b.');
}

function pgCode(error: unknown): string | undefined {
  if (typeof error === 'object' && error !== null && 'code' in error) {
    const code = error.code;
    return typeof code === 'string' ? code : undefined;
  }
  return undefined;
}

type TopicRow = {
  id: string;
  slug: string;
  status: string;
  revision: number;
  read_time_min: number;
  category_key: string | null;
  category_name: string | null;
  title: string | null;
  teaser: string | null;
  story: unknown;
  guide: unknown;
  fallback: boolean;
};

const textJoin = `
  left join dilemma_translations requested
    on requested.dilemma_id = d.id and requested.locale = $lang
  left join dilemma_translations fallback
    on fallback.dilemma_id = d.id and fallback.locale = 'en'
`;

const listSql = `
  select d.id, d.slug, d.status, d.revision, d.sort_order, d.published_at,
         coalesce(requested.title, fallback.title) as title,
         category_text.name as category_name,
         (requested.title is null and fallback.title is not null) as fallback,
         vote.option_id as voted_option,
         short.short_label as voted_short_label
  from dilemmas d
  ${textJoin.replaceAll('$lang', '$1')}
  left join topics t on t.id = d.topic_id
  left join category_translations category_text
    on category_text.category_id = t.category_id
   and category_text.locale = case when requested.title is null then 'en'::app_locale else $1::app_locale end
  left join dilemma_votes vote
    on vote.dilemma_id = d.id and vote.device_id = $2
  left join dilemma_option_translations short
    on short.dilemma_id = d.id
   and short.option_key = vote.option_id
   and short.locale = case when requested.title is null then 'en'::app_locale else $1::app_locale end
  where d.status = 'published'
  order by (vote.option_id is not null), d.sort_order asc, d.published_at desc nulls last
`;

const detailSql = `
  select d.id, d.slug, d.status, d.revision, d.sort_order, d.published_at,
         d.context_shown,
         coalesce(requested.title, fallback.title) as title,
         coalesce(requested.situation_paragraphs, fallback.situation_paragraphs) as situation_paragraphs,
         coalesce(requested.question, fallback.question) as question,
         coalesce(requested.depends_on, fallback.depends_on) as depends_on,
         coalesce(requested.context_hint, fallback.context_hint) as context_hint,
         coalesce(requested.story, fallback.story) as story,
         coalesce(requested.practice_pitch, fallback.practice_pitch) as practice_pitch,
         coalesce(practice_requested.title, practice_fallback.title) as practice_title,
         coalesce(requested.bridge_text, fallback.bridge_text) as bridge_text,
         t.id as topic_id, t.slug as topic_slug,
         coalesce(topic_requested.title, topic_fallback.title) as topic_title,
         c.key as category_key,
         category_text.name as category_name,
         (requested.title is null and fallback.title is not null) as fallback,
         vote.option_id as voted_option
  from dilemmas d
  left join dilemma_translations requested
    on requested.dilemma_id = d.id and requested.locale = $2
  left join dilemma_translations fallback
    on fallback.dilemma_id = d.id and fallback.locale = 'en'
  left join topics t on t.id = d.topic_id
  left join topic_translations topic_requested
    on topic_requested.topic_id = t.id and topic_requested.locale = $2
  left join topic_translations topic_fallback
    on topic_fallback.topic_id = t.id and topic_fallback.locale = 'en'
  left join categories c on c.id = t.category_id
  left join category_translations category_text
    on category_text.category_id = c.id
   and category_text.locale = case when requested.title is null then 'en'::app_locale else $2::app_locale end
  left join dilemma_votes vote
    on vote.dilemma_id = d.id and vote.device_id = $3
  left join practices practice on practice.id = d.recommended_practice_id
  left join practice_translations practice_requested
    on practice_requested.practice_id = practice.id and practice_requested.locale = $2
  left join practice_translations practice_fallback
    on practice_fallback.practice_id = practice.id and practice_fallback.locale = 'en'
  where d.id = $1
`;

const optionSql = `
  select o.option_key,
         coalesce(requested.label, fallback.label) as label,
         coalesce(requested.cost, fallback.cost) as cost,
         coalesce(requested.short_label, fallback.short_label) as short_label,
         coalesce(requested.reaction, fallback.reaction) as reaction,
         coalesce(requested.behind, fallback.behind) as behind
  from dilemma_options o
  left join dilemma_option_translations requested
    on requested.dilemma_id = o.dilemma_id
   and requested.option_key = o.option_key
   and requested.locale = $2
  left join dilemma_option_translations fallback
    on fallback.dilemma_id = o.dilemma_id
   and fallback.option_key = o.option_key
   and fallback.locale = 'en'
  where o.dilemma_id = $1
  order by o.option_key
`;

const topicSql = `
  select t.id, t.slug, t.status, t.revision, t.read_time_min,
         c.key as category_key,
         category_text.name as category_name,
         coalesce(requested.title, fallback.title) as title,
         coalesce(requested.teaser, fallback.teaser) as teaser,
         coalesce(requested.story, fallback.story) as story,
         coalesce(requested.guide, fallback.guide) as guide,
         (requested.title is null and fallback.title is not null) as fallback
  from topics t
  left join topic_translations requested
    on requested.topic_id = t.id and requested.locale = $3
  left join topic_translations fallback
    on fallback.topic_id = t.id and fallback.locale = 'en'
  left join categories c on c.id = t.category_id
  left join category_translations category_text
    on category_text.category_id = c.id
   and category_text.locale = case when requested.title is null then 'en'::app_locale else $3::app_locale end
  where t.slug = $1 or t.id = $2
  limit 1
`;
