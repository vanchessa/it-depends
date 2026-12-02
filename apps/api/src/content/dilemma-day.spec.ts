import { chooseDilemmaOfDay, votePercents } from './dilemma-day';

describe('dilemma of the day', () => {
  const published = [
    { id: 'older', order: 1, publishedAt: '2026-01-01' },
    { id: 'newer-same-order', order: 2, publishedAt: '2026-02-01' },
    { id: 'later', order: 2, publishedAt: '2026-03-01' },
  ];

  it('keeps a scheduled dilemma when it is still available', () => {
    expect(chooseDilemmaOfDay('later', published, new Set(['older']))).toBe(
      'later',
    );
  });

  it('picks the next unused dilemma by order, newer first on a tie', () => {
    expect(chooseDilemmaOfDay(null, published, new Set(['older']))).toBe(
      'later',
    );
  });

  it('starts the cycle again after every dilemma has been the day', () => {
    expect(
      chooseDilemmaOfDay(
        null,
        published,
        new Set(['older', 'newer-same-order', 'later']),
      ),
    ).toBe('older');
  });
});

describe('vote percentages', () => {
  it('rounds to whole numbers that add up to 100', () => {
    expect(votePercents(2, 1)).toEqual({ a: 67, b: 33 });
    expect(votePercents(1, 1)).toEqual({ a: 50, b: 50 });
  });
});
