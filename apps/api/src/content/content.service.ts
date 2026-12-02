import {
  Injectable,
  NotFoundException,
  ServiceUnavailableException,
} from '@nestjs/common';
import { DatabaseService } from '../database/database.service';
import { isUuid, listWindow } from './content-query';

const TOPIC_SORTS = {
  slug: 't.slug',
  status: 't.status',
  sort_order: 't.sort_order',
  updated_at: 't.updated_at',
  title_uk: 'uk.title',
  title_en: 'en.title',
};

const DILEMMA_SORTS = {
  slug: 'd.slug',
  status: 'd.status',
  updated_at: 'd.updated_at',
  title_uk: 'uk.title',
  title_en: 'en.title',
  topic: 't.slug',
};

const PRACTICE_SORTS = {
  slug: 'p.slug',
  status: 'p.status',
  updated_at: 'p.updated_at',
  title_uk: 'uk.title',
  title_en: 'en.title',
  topic: 't.slug',
};

type ListResult<T> = { rows: T[]; total: number };

@Injectable()
export class ContentService {
  constructor(private readonly database: DatabaseService) {}

  listTopics(query: Record<string, unknown>) {
    const window = listWindow(query, TOPIC_SORTS, 'sort_order');
    return this.list<TopicRow>(
      `
        select t.id, t.slug, t.status::text, t.audience_role::text,
               t.sort_order, t.created_at, t.updated_at,
               uk.title as title_uk, en.title as title_en,
               count(*) over()::int as total_count
        from public.topics t
        left join public.topic_translations uk
          on uk.topic_id = t.id and uk.locale = 'uk'
        left join public.topic_translations en
          on en.topic_id = t.id and en.locale = 'en'
        where ($1::text is null
          or t.slug ilike $1
          or coalesce(uk.title, '') ilike $1
          or coalesce(en.title, '') ilike $1)
        order by ${window.sort} ${window.order}, t.slug asc
        limit $2 offset $3
      `,
      window,
      mapTopic,
    );
  }

  getTopic(id: string) {
    return this.one(
      id,
      `
        select t.id, t.slug, t.status::text, t.audience_role::text,
               t.sort_order, t.created_at, t.updated_at,
               coalesce(
                 jsonb_object_agg(
                   tr.locale,
                   jsonb_build_object('title', tr.title, 'summary', tr.summary)
                 ) filter (where tr.locale is not null),
                 '{}'::jsonb
               ) as translations
        from public.topics t
        left join public.topic_translations tr on tr.topic_id = t.id
        where t.id = $1
        group by t.id
      `,
      (row: TopicRow) => ({
        ...mapTopic(row),
        translations: row.translations ?? {},
      }),
    );
  }

  listDilemmas(query: Record<string, unknown>) {
    const window = listWindow(query, DILEMMA_SORTS, 'updated_at');
    return this.list<DilemmaRow>(
      `
        select d.id, d.slug, d.status::text, d.topic_id, t.slug as topic_slug,
               d.recommended_practice_id, d.created_at, d.updated_at,
               uk.title as title_uk, en.title as title_en,
               count(*) over()::int as total_count
        from public.dilemmas d
        join public.topics t on t.id = d.topic_id
        left join public.dilemma_translations uk
          on uk.dilemma_id = d.id and uk.locale = 'uk'
        left join public.dilemma_translations en
          on en.dilemma_id = d.id and en.locale = 'en'
        where ($1::text is null
          or d.slug ilike $1
          or coalesce(uk.title, '') ilike $1
          or coalesce(en.title, '') ilike $1)
        order by ${window.sort} ${window.order}, d.slug asc
        limit $2 offset $3
      `,
      window,
      mapDilemma,
    );
  }

  getDilemma(id: string) {
    return this.one(
      id,
      `
        select d.id, d.slug, d.status::text, d.topic_id, t.slug as topic_slug,
               d.recommended_practice_id, d.created_at, d.updated_at,
               coalesce(
                 jsonb_object_agg(
                   tr.locale,
                   jsonb_build_object(
                     'title', tr.title,
                     'situation', tr.situation,
                     'choiceA', tr.choice_a,
                     'choiceB', tr.choice_b,
                     'debrief', tr.debrief
                   )
                 ) filter (where tr.locale is not null),
                 '{}'::jsonb
               ) as translations
        from public.dilemmas d
        join public.topics t on t.id = d.topic_id
        left join public.dilemma_translations tr on tr.dilemma_id = d.id
        where d.id = $1
        group by d.id, t.slug
      `,
      (row: DilemmaRow) => ({
        ...mapDilemma(row),
        translations: row.translations ?? {},
      }),
    );
  }

  listPractices(query: Record<string, unknown>) {
    const window = listWindow(query, PRACTICE_SORTS, 'updated_at');
    return this.list<PracticeRow>(
      `
        select p.id, p.slug, p.status::text, p.topic_id, t.slug as topic_slug,
               p.created_at, p.updated_at,
               uk.title as title_uk, en.title as title_en,
               count(*) over()::int as total_count
        from public.practices p
        join public.topics t on t.id = p.topic_id
        left join public.practice_translations uk
          on uk.practice_id = p.id and uk.locale = 'uk'
        left join public.practice_translations en
          on en.practice_id = p.id and en.locale = 'en'
        where ($1::text is null
          or p.slug ilike $1
          or coalesce(uk.title, '') ilike $1
          or coalesce(en.title, '') ilike $1)
        order by ${window.sort} ${window.order}, p.slug asc
        limit $2 offset $3
      `,
      window,
      mapPractice,
    );
  }

  getPractice(id: string) {
    return this.one(
      id,
      `
        select p.id, p.slug, p.status::text, p.topic_id, t.slug as topic_slug,
               p.created_at, p.updated_at,
               coalesce(
                 jsonb_object_agg(
                   tr.locale,
                   jsonb_build_object('title', tr.title, 'body', tr.body)
                 ) filter (where tr.locale is not null),
                 '{}'::jsonb
               ) as translations
        from public.practices p
        join public.topics t on t.id = p.topic_id
        left join public.practice_translations tr on tr.practice_id = p.id
        where p.id = $1
        group by p.id, t.slug
      `,
      (row: PracticeRow) => ({
        ...mapPractice(row),
        translations: row.translations ?? {},
      }),
    );
  }

  private async list<T extends { total_count: number }>(
    sql: string,
    window: { search: string | null; limit: number; offset: number },
    mapRow: (row: T) => unknown,
  ): Promise<ListResult<unknown>> {
    const rows = await this.rows<T>(sql, [
      window.search,
      window.limit,
      window.offset,
    ]);
    return {
      rows: rows.map(mapRow),
      total: rows[0]?.total_count ?? 0,
    };
  }

  private async one<T>(id: string, sql: string, mapRow: (row: T) => unknown) {
    if (!isUuid(id)) {
      throw new NotFoundException('Record not found.');
    }
    const rows = await this.rows<T>(sql, [id]);
    const row = rows[0];
    if (!row) {
      throw new NotFoundException('Record not found.');
    }
    return mapRow(row);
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
    } catch {
      throw new ServiceUnavailableException('Database is unavailable.');
    }
  }
}

type TopicRow = {
  id: string;
  slug: string;
  status: string;
  audience_role: string;
  sort_order: number;
  created_at: Date;
  updated_at: Date;
  title_uk: string | null;
  title_en: string | null;
  total_count: number;
  translations?: unknown;
};

type DilemmaRow = {
  id: string;
  slug: string;
  status: string;
  topic_id: string;
  topic_slug: string;
  recommended_practice_id: string | null;
  created_at: Date;
  updated_at: Date;
  title_uk: string | null;
  title_en: string | null;
  total_count: number;
  translations?: unknown;
};

type PracticeRow = {
  id: string;
  slug: string;
  status: string;
  topic_id: string;
  topic_slug: string;
  created_at: Date;
  updated_at: Date;
  title_uk: string | null;
  title_en: string | null;
  total_count: number;
  translations?: unknown;
};

function mapTopic(row: TopicRow) {
  return {
    id: row.id,
    slug: row.slug,
    status: row.status,
    audienceRole: row.audience_role,
    sortOrder: row.sort_order,
    titleUk: row.title_uk,
    titleEn: row.title_en,
    createdAt: row.created_at,
    updatedAt: row.updated_at,
  };
}

function mapDilemma(row: DilemmaRow) {
  return {
    id: row.id,
    slug: row.slug,
    status: row.status,
    topicId: row.topic_id,
    topicSlug: row.topic_slug,
    recommendedPracticeId: row.recommended_practice_id,
    titleUk: row.title_uk,
    titleEn: row.title_en,
    createdAt: row.created_at,
    updatedAt: row.updated_at,
  };
}

function mapPractice(row: PracticeRow) {
  return {
    id: row.id,
    slug: row.slug,
    status: row.status,
    topicId: row.topic_id,
    topicSlug: row.topic_slug,
    titleUk: row.title_uk,
    titleEn: row.title_en,
    createdAt: row.created_at,
    updatedAt: row.updated_at,
  };
}
