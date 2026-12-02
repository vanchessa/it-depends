export type DayCandidate = {
  id: string;
  order: number;
  publishedAt: string | null;
};

export function chooseDilemmaOfDay(
  scheduledId: string | null,
  published: DayCandidate[],
  usedIds: ReadonlySet<string>,
): string | null {
  if (scheduledId && published.some((item) => item.id === scheduledId)) {
    return scheduledId;
  }

  const ranked = [...published].sort(compareDayOrder);
  const fresh = ranked.find((item) => !usedIds.has(item.id));
  return fresh?.id ?? ranked[0]?.id ?? null;
}

function compareDayOrder(left: DayCandidate, right: DayCandidate): number {
  if (left.order !== right.order) {
    return left.order - right.order;
  }
  return (right.publishedAt ?? '').localeCompare(left.publishedAt ?? '');
}

export function votePercents(
  votesA: number,
  votesB: number,
): { a: number; b: number } {
  const total = votesA + votesB;
  if (total <= 0) {
    return { a: 0, b: 0 };
  }
  const a = Math.round((votesA / total) * 100);
  return { a, b: 100 - a };
}
