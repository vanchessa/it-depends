import { isUuid, listWindow } from './content-query';

const sorts = {
  slug: 't.slug',
  updated_at: 't.updated_at',
};

describe('content list window', () => {
  it('uses a safe default sort and page', () => {
    expect(listWindow({}, sorts, 'slug')).toEqual({
      offset: 0,
      limit: 50,
      sort: 't.slug',
      order: 'asc',
      search: null,
    });
  });

  it('ignores a sort column that is not on the allow list', () => {
    expect(
      listWindow(
        {
          _start: '10',
          _end: '20',
          _sort: 'password',
          _order: 'desc',
          q: 'ba',
        },
        sorts,
        'slug',
      ),
    ).toEqual({
      offset: 10,
      limit: 10,
      sort: 't.slug',
      order: 'desc',
      search: '%ba%',
    });
  });

  it('accepts only uuid identifiers', () => {
    expect(isUuid('11111111-1111-4111-8111-111111111111')).toBe(true);
    expect(isUuid('topics')).toBe(false);
  });
});
