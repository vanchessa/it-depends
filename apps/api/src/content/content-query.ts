const DEFAULT_LIMIT = 50;
const MAX_LIMIT = 100;

export type ListWindow = {
  offset: number;
  limit: number;
  sort: string;
  order: 'asc' | 'desc';
  search: string | null;
};

export function listWindow(
  query: Record<string, unknown>,
  allowedSorts: Record<string, string>,
  defaultSort: string,
): ListWindow {
  const start = boundedInt(query._start, 0, 10_000);
  const requestedEnd = boundedInt(query._end, start + DEFAULT_LIMIT, 10_000);
  const end = requestedEnd > start ? requestedEnd : start + DEFAULT_LIMIT;
  const limit = Math.min(end - start, MAX_LIMIT);
  const requestedSort = stringValue(query._sort);
  const sort =
    requestedSort && allowedSorts[requestedSort]
      ? allowedSorts[requestedSort]
      : allowedSorts[defaultSort];
  const order =
    stringValue(query._order)?.toLowerCase() === 'desc' ? 'desc' : 'asc';
  const rawSearch = stringValue(query.q)?.trim() ?? '';

  return {
    offset: start,
    limit,
    sort,
    order,
    search: rawSearch ? `%${rawSearch}%` : null,
  };
}

function boundedInt(value: unknown, fallback: number, max: number): number {
  const parsed = Number(stringValue(value));
  if (!Number.isInteger(parsed) || parsed < 0) {
    return fallback;
  }
  return Math.min(parsed, max);
}

function stringValue(value: unknown): string | undefined {
  return typeof value === 'string' ? value : undefined;
}

export function isUuid(value: string): boolean {
  return /^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i.test(
    value,
  );
}
