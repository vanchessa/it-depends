-- Dev seed: 8 categories, 8 topics, 8 practices, 20 dilemmas.
-- Re-run does nothing when the first topic is already there.
-- Hand-written sample content, not an import from a skill.

do $seed$
begin
  if exists (select 1 from public.topics where slug = 'checkable-criteria') then
    return;
  end if;

  insert into public.categories (id, key, sort_order) values
    ('c1000000-0000-4000-8000-000000000001', 'requirements', 1),
    ('c1000000-0000-4000-8000-000000000002', 'stakeholders', 2),
    ('c1000000-0000-4000-8000-000000000003', 'scope', 3),
    ('c1000000-0000-4000-8000-000000000004', 'priority', 4),
    ('c1000000-0000-4000-8000-000000000005', 'discovery', 5),
    ('c1000000-0000-4000-8000-000000000006', 'communication', 6),
    ('c1000000-0000-4000-8000-000000000007', 'data', 7),
    ('c1000000-0000-4000-8000-000000000008', 'delivery', 8);

  insert into public.category_translations (category_id, locale, name) values
    ('c1000000-0000-4000-8000-000000000001', 'uk', 'Вимоги'),
    ('c1000000-0000-4000-8000-000000000001', 'en', 'Requirements'),
    ('c1000000-0000-4000-8000-000000000002', 'uk', 'Стейкхолдери'),
    ('c1000000-0000-4000-8000-000000000002', 'en', 'Stakeholders'),
    ('c1000000-0000-4000-8000-000000000003', 'uk', 'Скоуп'),
    ('c1000000-0000-4000-8000-000000000003', 'en', 'Scope'),
    ('c1000000-0000-4000-8000-000000000004', 'uk', 'Пріоритети'),
    ('c1000000-0000-4000-8000-000000000004', 'en', 'Priorities'),
    ('c1000000-0000-4000-8000-000000000005', 'uk', 'Дискавері'),
    ('c1000000-0000-4000-8000-000000000005', 'en', 'Discovery'),
    ('c1000000-0000-4000-8000-000000000006', 'uk', 'Комунікація'),
    ('c1000000-0000-4000-8000-000000000006', 'en', 'Communication'),
    ('c1000000-0000-4000-8000-000000000007', 'uk', 'Дані'),
    ('c1000000-0000-4000-8000-000000000007', 'en', 'Data'),
    ('c1000000-0000-4000-8000-000000000008', 'uk', 'Поставка'),
    ('c1000000-0000-4000-8000-000000000008', 'en', 'Delivery');

  insert into public.topics (
    id, slug, status, category_id, sort_order, read_time_min,
    published_at, internal_note
  ) values
    ('a2000000-0000-4000-8000-000000000001', 'checkable-criteria', 'published', 'c1000000-0000-4000-8000-000000000001', 1, 3, now(), 'dev seed 2026-12-04'),
    ('a2000000-0000-4000-8000-000000000002', 'silent-stakeholder', 'published', 'c1000000-0000-4000-8000-000000000002', 2, 3, now(), 'dev seed 2026-12-04'),
    ('a2000000-0000-4000-8000-000000000003', 'scope-creep', 'published', 'c1000000-0000-4000-8000-000000000003', 3, 3, now(), 'dev seed 2026-12-04'),
    ('a2000000-0000-4000-8000-000000000004', 'two-priorities', 'published', 'c1000000-0000-4000-8000-000000000004', 4, 3, now(), 'dev seed 2026-12-04'),
    ('a2000000-0000-4000-8000-000000000005', 'workshop-or-document', 'published', 'c1000000-0000-4000-8000-000000000005', 5, 4, now(), 'dev seed 2026-12-04'),
    ('a2000000-0000-4000-8000-000000000006', 'honest-status', 'published', 'c1000000-0000-4000-8000-000000000006', 6, 3, now(), 'dev seed 2026-12-04'),
    ('a2000000-0000-4000-8000-000000000007', 'data-without-owner', 'published', 'c1000000-0000-4000-8000-000000000007', 7, 3, now(), 'dev seed 2026-12-04'),
    ('a2000000-0000-4000-8000-000000000008', 'release-promise', 'published', 'c1000000-0000-4000-8000-000000000008', 8, 4, now(), 'dev seed 2026-12-04');

  insert into public.practices (
    id, topic_id, slug, status, effort, published_at, internal_note
  ) values
    ('b3000000-0000-4000-8000-000000000001', 'a2000000-0000-4000-8000-000000000001', 'one-checkable-criterion', 'published', '30 min', now(), 'dev seed 2026-12-04'),
    ('b3000000-0000-4000-8000-000000000002', 'a2000000-0000-4000-8000-000000000002', 'name-the-decider', 'published', '20 min', now(), 'dev seed 2026-12-04'),
    ('b3000000-0000-4000-8000-000000000003', 'a2000000-0000-4000-8000-000000000003', 'park-one-request', 'published', '15 min', now(), 'dev seed 2026-12-04'),
    ('b3000000-0000-4000-8000-000000000004', 'a2000000-0000-4000-8000-000000000004', 'one-slot-two-names', 'published', '30 min', now(), 'dev seed 2026-12-04'),
    ('b3000000-0000-4000-8000-000000000005', 'a2000000-0000-4000-8000-000000000005', 'three-line-note', 'published', '20 min', now(), 'dev seed 2026-12-04'),
    ('b3000000-0000-4000-8000-000000000006', 'a2000000-0000-4000-8000-000000000006', 'yellow-with-a-fact', 'published', '15 min', now(), 'dev seed 2026-12-04'),
    ('b3000000-0000-4000-8000-000000000007', 'a2000000-0000-4000-8000-000000000007', 'one-field-three-meanings', 'published', '30 min', now(), 'dev seed 2026-12-04'),
    ('b3000000-0000-4000-8000-000000000008', 'a2000000-0000-4000-8000-000000000008', 'date-has-an-owner', 'published', '20 min', now(), 'dev seed 2026-12-04');

  insert into public.topic_translations (
    topic_id, locale, title, summary, teaser, translation_status, bridge_text, story, guide, example
  ) values
    (
      'a2000000-0000-4000-8000-000000000001', 'uk',
      'Критерії, які можна перевірити',
      'Готово — це перевірка, а не настрій на демо.',
      'Готово — це перевірка, а не настрій на демо.',
      'reviewed',
      'Сторю без перевірки команда домальовує мовчки.',
      jsonb_build_object('paragraphs', jsonb_build_array('На демо всі кивнули. Через день з''ясувалось, що «зручно» для продажу і «зручно» для сапорту — різні екрани.'), 'punchline', 'Критерій закінчує суперечку до того, як вона почнеться.'),
      jsonb_build_object('what', 'Критерій приймання каже, як перевірити сторю без автора в кімнаті.', 'helps_when', 'Сторю бере інша людина: розробка, QA, черговий аналітик.', 'not_when', 'Ви ще не знаєте, яку проблему розв''язуєте. Тоді критерій лише зацементує туман.', 'mistakes', 'Писати «працює коректно» і «зручно для користувача». Це побажання, не перевірка.', 'patterns', jsonb_build_array('Одна перевірка — одна дія і один видимий результат.', 'Якщо критерій не може виконати QA сам, його ще немає.')),
      jsonb_build_object('title', 'Кнопка збереження', 'bad', 'Дані зберігаються коректно.', 'better', 'Після «Зберегти» замовлення з''являється в списку сапорту зі статусом «нове», без перезавантаження.')
    ),
    (
      'a2000000-0000-4000-8000-000000000001', 'en',
      'Criteria you can actually check',
      'Done is a check, not a mood at the demo.',
      'Done is a check, not a mood at the demo.',
      'reviewed',
      'A story with no check gets finished in someone''s head.',
      jsonb_build_object('paragraphs', jsonb_build_array('Everyone nodded at the demo. The next day, "easy" for sales and "easy" for support turned out to be different screens.'), 'punchline', 'A criterion ends the argument before it starts.'),
      jsonb_build_object('what', 'An acceptance criterion says how to check a story without its author in the room.', 'helps_when', 'Someone else will build or test it.', 'not_when', 'You still do not know which problem you are solving. A criterion only freezes the fog.', 'mistakes', 'Writing "works correctly" and "easy for the user". That is a wish, not a check.', 'patterns', jsonb_build_array('One check is one action and one visible result.', 'If QA cannot run it alone, it is not a criterion yet.')),
      jsonb_build_object('title', 'The save button', 'bad', 'Data is saved correctly.', 'better', 'After Save, the order shows up in the support list as New, without a reload.')
    ),
    (
      'a2000000-0000-4000-8000-000000000002', 'uk',
      'Хто тут вирішує',
      'Мовчання — теж відповідь, тільки без підпису.',
      'Мовчання — теж відповідь, тільки без підпису.',
      'reviewed',
      'Поки не названий той, хто каже так, рішення немає.',
      jsonb_build_object('paragraphs', jsonb_build_array('Спека тиждень лежала в пошті. Усі були «в курсі». Ніхто не був власником так.'), 'punchline', 'Людина, яка вирішує, або названа, або ви вирішуєте замість неї.'),
      jsonb_build_object('what', 'Власник рішення — це роль, не посада в підписі листа.', 'helps_when', 'Питання стоїть, а зустрічі множаться.', 'not_when', 'Рішення вже ухвалили й треба лише повідомити. Не збирайте комісію для оголошення.', 'mistakes', 'Плутати поінформованого з тим, хто має право сказати ні.', 'patterns', jsonb_build_array('Одне питання — одне ім''я.', 'Якщо імені немає до кінця дня, запишіть, хто вирішив мовчанням.')),
      jsonb_build_object('title', 'Підпис на спеку', 'bad', 'Надіслав усім, чекаю коментарів.', 'better', 'Оксано, без твого так до п''ятниці беремо варіант Б. Напиши, якщо ні.')
    ),
    (
      'a2000000-0000-4000-8000-000000000002', 'en',
      'Who actually decides',
      'Silence is an answer. It just has no signature.',
      'Silence is an answer. It just has no signature.',
      'reviewed',
      'Until someone is named, there is no decision.',
      jsonb_build_object('paragraphs', jsonb_build_array('The spec sat in inboxes for a week. Everyone was "aware". Nobody owned the yes.'), 'punchline', 'Either you name the decider, or you decide for them.'),
      jsonb_build_object('what', 'A decision owner is a role, not a job title in the email signature.', 'helps_when', 'The question is stuck and the meetings keep multiplying.', 'not_when', 'The decision is already made and you only need to tell people.', 'mistakes', 'Treating someone who was informed as someone who can say no.', 'patterns', jsonb_build_array('One question, one name.', 'If there is no name by the end of the day, write down who decided by staying quiet.')),
      jsonb_build_object('title', 'Signing the spec', 'bad', 'Sent it to everyone, waiting for comments.', 'better', 'Oksana, without your yes by Friday we take option B. Write if that is wrong.')
    ),
    (
      'a2000000-0000-4000-8000-000000000003', 'uk',
      'Куди дівати нове прохання',
      '«П''ять хвилин» рідко тривають п''ять хвилин.',
      '«П''ять хвилин» рідко тривають п''ять хвилин.',
      'reviewed',
      'Маленьке прохання теж займає чийсь день.',
      jsonb_build_object('paragraphs', jsonb_build_array('Поле додали «швидко». Звіт, який на нього дивився, зламався в суботу.'), 'punchline', 'Скоуп росте не від жадібності. Він росте від ввічливості.'),
      jsonb_build_object('what', 'Керування скоупом — це місце для прохання, а не характер, з яким ви відмовляєте.', 'helps_when', 'Ідея жива, а слот уже зайнятий.', 'not_when', 'Прохання закриває дефект, який ви самі випустили. Це не нова фіча.', 'mistakes', 'Казати «гляну» замість «ні» або «наступного разу».', 'patterns', jsonb_build_array('Кожне так називає, що випадає.', 'Усне так того ж дня стає рядком у тікеті.')),
      jsonb_build_object('title', 'Ще одне поле', 'bad', 'Та гаразд, впишемо, там роботи немає.', 'better', 'Кладу в беклог на наступний спринт. У цей уже не влазить без того, щоб випала розсилка.')
    ),
    (
      'a2000000-0000-4000-8000-000000000003', 'en',
      'Where a new request goes',
      '"Five minutes" rarely takes five minutes.',
      '"Five minutes" rarely takes five minutes.',
      'reviewed',
      'A small request still spends someone''s day.',
      jsonb_build_object('paragraphs', jsonb_build_array('The field was added "quickly". The report that read it broke on Saturday.'), 'punchline', 'Scope grows from politeness, not from greed.'),
      jsonb_build_object('what', 'Scope control is a place for the request, not a personality trait.', 'helps_when', 'The idea is alive and the slot is already taken.', 'not_when', 'The request fixes a defect you shipped. That is not a new feature.', 'mistakes', 'Saying "I''ll look" instead of "no" or "next time".', 'patterns', jsonb_build_array('Every yes names what drops out.', 'A spoken yes becomes a ticket the same day.')),
      jsonb_build_object('title', 'One more field', 'bad', 'Sure, we will squeeze it in, there is no work there.', 'better', 'It goes to the next sprint. This one cannot take it without dropping the mailing.')
    ),
    (
      'a2000000-0000-4000-8000-000000000004', 'uk',
      'Коли пріоритетів два',
      'Номер один, сказаний двічі, не ділиться навпіл.',
      'Номер один, сказаний двічі, не ділиться навпіл.',
      'reviewed',
      'Два перші пріоритети — це відсутність вибору.',
      jsonb_build_object('paragraphs', jsonb_build_array('Обидва директори були впевнені, що другий «зрозуміє». Не зрозумів ніхто, крім команди, яка сиділа між ними.'), 'punchline', 'Пріоритет існує лише тоді, коли щось інше стоїть за ним у черзі.'),
      jsonb_build_object('what', 'Пріоритет — це порядок у черзі з однією головою, а не гучність прохання.', 'helps_when', 'Два важливих прохання претендують на той самий слот.', 'not_when', 'Одне з них — аварія, яка вже б''є по грошах. Тоді черга коротка.', 'mistakes', 'Ділити команду навпіл, щоб нікого не образити. Ображаються потім обидва.', 'patterns', jsonb_build_array('Один слот — одне ім''я замовника.', 'Конфлікт піднімайте тим, хто його створив, а не командою.')),
      jsonb_build_object('title', 'Два листи вранці', 'bad', 'Зробимо обидва, якось.', 'better', 'Слот один. Ось що входить і що зсувається. Вирішіть удвох до планування.')
    ),
    (
      'a2000000-0000-4000-8000-000000000004', 'en',
      'When there are two priorities',
      'Number one, said twice, does not split in half.',
      'Number one, said twice, does not split in half.',
      'reviewed',
      'Two first priorities means nobody chose.',
      jsonb_build_object('paragraphs', jsonb_build_array('Both directors were sure the other one would "understand". The only people who understood were the ones stuck between them.'), 'punchline', 'A priority exists only when something else waits behind it.'),
      jsonb_build_object('what', 'A priority is an order in a queue, not the volume of the request.', 'helps_when', 'Two important requests want the same slot.', 'not_when', 'One of them is an incident already hitting money. The queue is short then.', 'mistakes', 'Splitting the team in half so nobody is offended. Both get offended later.', 'patterns', jsonb_build_array('One slot, one requester''s name.', 'Take the conflict back to the people who created it.')),
      jsonb_build_object('title', 'Two emails in the morning', 'bad', 'We will do both, somehow.', 'better', 'There is one slot. Here is what fits and what slips. Decide together before planning.')
    ),
    (
      'a2000000-0000-4000-8000-000000000005', 'uk',
      'Розмова чи документ',
      'Зустріч без запису живе до кінця дня.',
      'Зустріч без запису живе до кінця дня.',
      'reviewed',
      'Формат має збігатися з тим, що ви хочете лишити після розмови.',
      jsonb_build_object('paragraphs', jsonb_build_array('Воркшоп був жвавий. У тікеті лишилось «обговорили онбординг».'), 'punchline', 'Якщо рішення не пережив дорогу до столу, його не було.'),
      jsonb_build_object('what', 'Формат фіксує, хто має зрозуміти рішення без вас.', 'helps_when', 'Треба або зібрати сенс у людей, або лишити слід для тих, кого не було.', 'not_when', 'Ви вже все вирішили і збираєте зустріч, щоб «залучити». Люди це чують.', 'mistakes', 'Товстий документ замість розмови і розмова замість жодного рядка.', 'patterns', jsonb_build_array('Після зустрічі — три рядки: що вирішили, що ні, хто перевіряє.', 'Документ під підпис тонший за те, що команда візьме в роботу.')),
      jsonb_build_object('title', 'Після воркшопу', 'bad', 'Ну, ми все проговорили.', 'better', 'Вирішили прибрати крок з листом. Не чіпаємо оплату. Перевіряє Іра на сторі 214.')
    ),
    (
      'a2000000-0000-4000-8000-000000000005', 'en',
      'A conversation or a document',
      'A meeting with no note lives until the end of the day.',
      'A meeting with no note lives until the end of the day.',
      'reviewed',
      'Pick the format for what has to remain after the talking.',
      jsonb_build_object('paragraphs', jsonb_build_array('The workshop was lively. The ticket said "discussed onboarding".'), 'punchline', 'If a decision dies on the way back to the desk, it never existed.'),
      jsonb_build_object('what', 'The format is how someone else understands the decision without you.', 'helps_when', 'You need to pull meaning out of people, or leave a trace for people who were not there.', 'not_when', 'You already decided and booked a meeting to "involve" them. People can tell.', 'mistakes', 'A thick document instead of a conversation, and a conversation instead of a single line.', 'patterns', jsonb_build_array('After the meeting, three lines: what you decided, what you did not, who checks.', 'A document for signature is thinner than what the team will build.')),
      jsonb_build_object('title', 'After the workshop', 'bad', 'Well, we talked it through.', 'better', 'We drop the email step. We do not touch payments. Ira checks it on story 214.')
    ),
    (
      'a2000000-0000-4000-8000-000000000006', 'uk',
      'Статус, якому вірять',
      'Зелений без факту — це побажання.',
      'Зелений без факту — це побажання.',
      'reviewed',
      'Статус корисний лише тоді, коли з нього видно, що робити.',
      jsonb_build_object('paragraphs', jsonb_build_array('Чотири тижні статус був зеленим. На демо не вистачило інтеграції, про яку «ще напишемо».'), 'punchline', 'Жовтий з фактом дешевший за зелений сюрприз.'),
      jsonb_build_object('what', 'Статус — це сигнал для чужого рішення, не звіт про настрій команди.', 'helps_when', 'Хтось поза командою вирішує, чекати, допомагати чи ескалювати.', 'not_when', 'Ви пишете статус, який ніхто не читає. Тоді коротший факт у тікеті чесніший.', 'mistakes', 'Ховати залежність, бо блокер «офіційно» не заведений.', 'patterns', jsonb_build_array('Колір плюс один факт плюс що треба від кого.', 'Дейлі, яке розв''язує сторю, закінчується в тікеті, не в коридорі.')),
      jsonb_build_object('title', 'П''ятничний звіт', 'bad', 'Все добре, рухаємось за планом.', 'better', 'Жовтий: немає відповіді від білінгу з вівторка. Без неї оплата не ввійде в реліз.')
    ),
    (
      'a2000000-0000-4000-8000-000000000006', 'en',
      'A status people can trust',
      'Green without a fact is a wish.',
      'Green without a fact is a wish.',
      'reviewed',
      'A status helps only when it shows what to do.',
      jsonb_build_object('paragraphs', jsonb_build_array('The status stayed green for four weeks. The demo was missing an integration someone was "going to mention".'), 'punchline', 'Yellow with a fact is cheaper than a green surprise.'),
      jsonb_build_object('what', 'A status is a signal for someone else''s decision, not a mood report.', 'helps_when', 'Someone outside the team must wait, help, or escalate.', 'not_when', 'Nobody reads the status. A shorter fact on the ticket is more honest.', 'mistakes', 'Hiding a dependency because the blocker was never "officially" filed.', 'patterns', jsonb_build_array('A color, one fact, and what you need from whom.', 'A standup that solves a story ends on the ticket, not in the hallway.')),
      jsonb_build_object('title', 'The Friday report', 'bad', 'All good, we are on track.', 'better', 'Yellow: no answer from billing since Tuesday. Without it, payments miss the release.')
    ),
    (
      'a2000000-0000-4000-8000-000000000007', 'uk',
      'Дані, у яких є власник',
      'Поле без словника означає те, що зручно сьогодні.',
      'Поле без словника означає те, що зручно сьогодні.',
      'reviewed',
      'Цифра без джерела починає жити окремо від таблиці.',
      jsonb_build_object('paragraphs', jsonb_build_array('«Активний клієнт» у продажах означав «був дзвінок», у білінгу — «є оплата». Рада порівняла два різні бізнеси.'), 'punchline', 'Власник поля — це людина, яка має право сказати, що означає значення.'),
      jsonb_build_object('what', 'Власник даних відповідає за сенс поля, не лише за доступ до таблиці.', 'helps_when', 'Одну цифру читають кілька функцій.', 'not_when', 'Вам потрібна разова вивантаження для себе. Не будуйте словник на серветці для одного слайда, але й не віддавайте слайд як факт.', 'mistakes', 'Віддавати звіт, у якому кожен відділ тихо підставив своє визначення.', 'patterns', jsonb_build_array('Одне поле — одне речення сенсу і одне ім''я.', 'Оцінка в листі позначається як оцінка.')),
      jsonb_build_object('title', 'Статус клієнта', 'bad', 'Ну, активний — це зрозуміло.', 'better', 'Активний: була оплата за останні 30 днів. Власник визначення — білінг. Продажі дивляться на окреме поле «був контакт».')
    ),
    (
      'a2000000-0000-4000-8000-000000000007', 'en',
      'Data that has an owner',
      'A field with no glossary means whatever is convenient today.',
      'A field with no glossary means whatever is convenient today.',
      'reviewed',
      'A number with no source starts a life of its own.',
      jsonb_build_object('paragraphs', jsonb_build_array('"Active customer" meant "we called them" in sales and "they paid" in billing. The board compared two different businesses.'), 'punchline', 'The owner of a field is the person allowed to say what a value means.'),
      jsonb_build_object('what', 'A data owner answers for the meaning of a field, not only for access to the table.', 'helps_when', 'Several functions read the same number.', 'not_when', 'You need a one-off extract for yourself. Do not build a glossary for a single slide, and do not present the slide as a fact.', 'mistakes', 'Sending a report where each department quietly used its own definition.', 'patterns', jsonb_build_array('One field, one sentence of meaning, one name.', 'An estimate in an email is labeled as an estimate.')),
      jsonb_build_object('title', 'Customer status', 'bad', 'Active is obvious.', 'better', 'Active means a payment in the last 30 days. Billing owns that definition. Sales uses a separate field, "was contacted".')
    ),
    (
      'a2000000-0000-4000-8000-000000000008', 'uk',
      'Обіцянка, яку можна вивезти',
      'Дата в листі клієнту вже є планом, навіть якщо команда її не бачила.',
      'Дата в листі клієнту вже є планом, навіть якщо команда її не бачила.',
      'reviewed',
      'Обіцянку або підтверджують, або виправляють того ж дня.',
      jsonb_build_object('paragraphs', jsonb_build_array('Акаунт назвав п''ятницю, бо клієнт просив «хоч якийсь орієнтир». У п''ятницю орієнтир став дедлайном.'), 'punchline', 'Дата без власника належить тому, хто перший написав її клієнту.'),
      jsonb_build_object('what', 'Обіцянка поставки має ім''я того, хто підтвердив обсяг і день.', 'helps_when', 'Хтось поза командою називає дату або шматок релізу.', 'not_when', 'Інцидент уже б''є по оплаті й виправлення маленьке. Там вирішує ризик, не роадмап.', 'mistakes', 'Мовчки підлаштовуватись під чужий лист або мовчки викатити половину екрана.', 'patterns', jsonb_build_array('Дата в зовнішньому листі має власника до кінця дня.', 'Частковий реліз називає, який шов побачить користувач.')),
      jsonb_build_object('title', 'Лист клієнту', 'bad', 'Я написав "орієнтовно в п''ятницю", це ж не зобов''язання.', 'better', 'П''ятниця можлива лише без звіту. Підтверджує команда сьогодні до 16:00, інакше я виправляю лист.')
    ),
    (
      'a2000000-0000-4000-8000-000000000008', 'en',
      'A promise you can ship',
      'A date in a client email is already a plan, even if the team never saw it.',
      'A date in a client email is already a plan, even if the team never saw it.',
      'reviewed',
      'A promise is confirmed or corrected the same day.',
      jsonb_build_object('paragraphs', jsonb_build_array('The account manager said Friday because the client wanted "some kind of date". On Friday the hint had become a deadline.'), 'punchline', 'A date with no owner belongs to whoever first wrote it to the client.'),
      jsonb_build_object('what', 'A delivery promise names who confirmed the scope and the day.', 'helps_when', 'Someone outside the team names a date or a slice of the release.', 'not_when', 'An incident is already hitting payments and the fix is small. Risk decides that, not the roadmap.', 'mistakes', 'Quietly chasing someone else''s email, or quietly shipping half a screen.', 'patterns', jsonb_build_array('A date in an external email has an owner before the day ends.', 'A partial release names the seam the user will see.')),
      jsonb_build_object('title', 'The client email', 'bad', 'I wrote "around Friday", that is not a commitment.', 'better', 'Friday works only without the report. The team confirms by 16:00 today, or I correct the email.')
    );

  insert into public.practice_translations (
    practice_id, locale, title, body, pitch, translation_status
  ) values
    ('b3000000-0000-4000-8000-000000000001', 'uk', 'Один критерій до планування', 'Візьми сторю, яку команда може взяти наступною. Напиши три перевірки: дія, дані, що бачить інша роль. Якщо третю не виходить сформулювати, сторю ще рано брати.', 'Три перевірки на одну сторю, до того як її візьмуть.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000001', 'en', 'One criterion before planning', 'Take the story the team might pick up next. Write three checks: the action, the data, and what another role sees. If you cannot write the third, the story is early.', 'Three checks on one story, before anyone picks it up.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000002', 'uk', 'Назви, хто каже так', 'Візьми питання, яке висить довше за день. Напиши одне ім''я і що станеться, якщо людина не відповість до конкретної години.', 'Одне ім''я на питання, яке вже залежалось.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000002', 'en', 'Name the person who says yes', 'Take a question that has been waiting for more than a day. Write one name, and what happens if they stay silent until a specific hour.', 'One name on a question that has already gone stale.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000003', 'uk', 'Припаркуй одне прохання', 'Візьми останнє «це ж швидко». Запиши, куди воно їде: цей спринт, наступний чи ні. Якщо цей, викресли інший рядок уголос.', 'Одне маленьке прохання отримує місце, не посмішку.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000003', 'en', 'Park one request', 'Take the latest "it is quick". Write where it goes: this sprint, the next one, or no. If it is this sprint, cross out another line out loud.', 'One small request gets a place, not a smile.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000004', 'uk', 'Один слот, два імені', 'Коли два прохання звучать як перші, надішли обом трьом рядками: що входить, що зсувається, до якої години потрібне їхнє так.', 'Конфлікт повертається тим, хто його створив.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000004', 'en', 'One slot, two names', 'When two requests both sound first, send both people three lines: what fits, what slips, and by when you need their yes.', 'The conflict goes back to the people who made it.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000005', 'uk', 'Три рядки після розмови', 'Після наступної зустрічі, де щось вирішили, напиши: що так, що ні, хто перевіряє. Надішли в той самий тред, поки люди ще в кімнаті.', 'Рішення доживає до тікета.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000005', 'en', 'Three lines after the conversation', 'After the next meeting that decides something, write what is in, what is out, and who checks. Send it to the same thread while people are still in the room.', 'The decision survives as far as the ticket.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000006', 'uk', 'Жовтий з одним фактом', 'У найближчому статусі заміни «все добре» на колір, один факт і що потрібно від кого. Якщо факту немає, статус ще рано фарбувати.', 'Статус, з якого видно дію.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000006', 'en', 'Yellow with one fact', 'In the next status, replace "all good" with a color, one fact, and what you need from whom. If there is no fact, the status is not ready to be colored.', 'A status that shows an action.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000007', 'uk', 'Одне поле, три сенси', 'Візьми поле, яке фігурує в чужому звіті. Запитай двох людей поза своєю командою, що воно означає. Розбіжність запиши одним реченням і надішли власнику.', 'Сенс поля перестає бути мовчазним.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000007', 'en', 'One field, three meanings', 'Take a field that shows up in someone else''s report. Ask two people outside your team what it means. Write the gap in one sentence and send it to the owner.', 'The meaning of the field stops being silent.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000008', 'uk', 'У дати з''являється власник', 'Знайди останню дату, яку хтось назвав клієнту. Напиши, хто її підтверджує і який обсяг у неї входить. Якщо підтвердження немає до кінця дня, дату треба виправити.', 'Чужа дата або стає нашою, або зникає з листа.', 'reviewed'),
    ('b3000000-0000-4000-8000-000000000008', 'en', 'A date gets an owner', 'Find the latest date someone gave a client. Write who confirms it and what scope it includes. If nobody confirms it today, the date has to be corrected.', 'Someone else''s date either becomes ours or leaves the email.', 'reviewed');

  insert into public.dilemmas (
    id, topic_id, slug, status, sort_order, context_shown,
    recommended_practice_id, published_at, internal_note
  ) values
    ('d1400000-0000-4000-8000-000000000001', 'a2000000-0000-4000-8000-000000000001', 'fuzzy-story-into-sprint', 'published', 1, '{Scrum,MVP}', 'b3000000-0000-4000-8000-000000000001', now() - interval '20 days', 'dev seed 2026-12-04'),
    ('d1400000-0000-4000-8000-000000000002', 'a2000000-0000-4000-8000-000000000001', 'demo-without-criteria', 'published', 2, '{Scrum,UAT}', 'b3000000-0000-4000-8000-000000000001', now() - interval '19 days', 'dev seed 2026-12-04'),
    ('d1400000-0000-4000-8000-000000000003', 'a2000000-0000-4000-8000-000000000002', 'waiting-for-a-signature', 'published', 3, '{B2B}', 'b3000000-0000-4000-8000-000000000002', now() - interval '18 days', 'dev seed 2026-12-04'),
    ('d1400000-0000-4000-8000-000000000004', 'a2000000-0000-4000-8000-000000000002', 'trust-the-proxy', 'published', 4, '{B2B,Product}', 'b3000000-0000-4000-8000-000000000002', now() - interval '17 days', 'dev seed 2026-12-04'),
    ('d1400000-0000-4000-8000-000000000005', 'a2000000-0000-4000-8000-000000000002', 'meeting-or-one-person', 'published', 5, '{Discovery}', 'b3000000-0000-4000-8000-000000000002', now() - interval '16 days', 'dev seed 2026-12-04'),
    ('d1400000-0000-4000-8000-000000000006', 'a2000000-0000-4000-8000-000000000003', 'five-minute-field', 'published', 6, '{Scrum,Product}', 'b3000000-0000-4000-8000-000000000003', now() - interval '15 days', 'dev seed 2026-12-04'),
    ('d1400000-0000-4000-8000-000000000007', 'a2000000-0000-4000-8000-000000000003', 'say-no-out-loud', 'published', 7, '{Stakeholder}', 'b3000000-0000-4000-8000-000000000003', now() - interval '14 days', 'dev seed 2026-12-04'),
    ('d1400000-0000-4000-8000-000000000008', 'a2000000-0000-4000-8000-000000000003', 'spoken-yes', 'published', 8, '{Discovery,Scrum}', 'b3000000-0000-4000-8000-000000000003', now() - interval '13 days', 'dev seed 2026-12-04'),
    ('d1400000-0000-4000-8000-000000000009', 'a2000000-0000-4000-8000-000000000004', 'two-number-ones', 'published', 9, '{Stakeholder,Scrum}', 'b3000000-0000-4000-8000-000000000004', now() - interval '12 days', 'dev seed 2026-12-04'),
    ('d4000000-0000-4000-8000-000000000010', 'a2000000-0000-4000-8000-000000000004', 'bug-or-promise', 'published', 10, '{Support,B2B}', 'b3000000-0000-4000-8000-000000000004', now() - interval '11 days', 'dev seed 2026-12-04'),
    ('d4000000-0000-4000-8000-000000000011', 'a2000000-0000-4000-8000-000000000004', 'roadmap-or-pain', 'published', 11, '{Support,Product}', 'b3000000-0000-4000-8000-000000000004', now() - interval '10 days', 'dev seed 2026-12-04'),
    ('d4000000-0000-4000-8000-000000000012', 'a2000000-0000-4000-8000-000000000005', 'workshop-without-people', 'published', 12, '{Discovery}', 'b3000000-0000-4000-8000-000000000005', now() - interval '9 days', 'dev seed 2026-12-04'),
    ('d4000000-0000-4000-8000-000000000013', 'a2000000-0000-4000-8000-000000000005', 'thick-doc-or-stories', 'published', 13, '{B2B,Scrum}', 'b3000000-0000-4000-8000-000000000005', now() - interval '8 days', 'dev seed 2026-12-04'),
    ('d4000000-0000-4000-8000-000000000014', 'a2000000-0000-4000-8000-000000000006', 'green-status', 'published', 14, '{Stakeholder}', 'b3000000-0000-4000-8000-000000000006', now() - interval '7 days', 'dev seed 2026-12-04'),
    ('d4000000-0000-4000-8000-000000000015', 'a2000000-0000-4000-8000-000000000006', 'forty-minute-standup', 'published', 15, '{Scrum}', 'b3000000-0000-4000-8000-000000000006', now() - interval '6 days', 'dev seed 2026-12-04'),
    ('d4000000-0000-4000-8000-000000000016', 'a2000000-0000-4000-8000-000000000007', 'field-with-three-meanings', 'published', 16, '{B2B}', 'b3000000-0000-4000-8000-000000000007', now() - interval '5 days', 'dev seed 2026-12-04'),
    ('d4000000-0000-4000-8000-000000000017', 'a2000000-0000-4000-8000-000000000007', 'number-by-morning', 'published', 17, '{Stakeholder}', 'b3000000-0000-4000-8000-000000000007', now() - interval '4 days', 'dev seed 2026-12-04'),
    ('d4000000-0000-4000-8000-000000000018', 'a2000000-0000-4000-8000-000000000008', 'date-already-sent', 'published', 18, '{B2B,Release}', 'b3000000-0000-4000-8000-000000000008', now() - interval '3 days', 'dev seed 2026-12-04'),
    ('d4000000-0000-4000-8000-000000000019', 'a2000000-0000-4000-8000-000000000008', 'friday-hotfix', 'published', 19, '{Support,Release}', 'b3000000-0000-4000-8000-000000000008', now() - interval '2 days', 'dev seed 2026-12-04'),
    ('d4000000-0000-4000-8000-000000000020', 'a2000000-0000-4000-8000-000000000008', 'half-a-release', 'published', 20, '{Release,Product}', 'b3000000-0000-4000-8000-000000000008', now() - interval '1 day', 'dev seed 2026-12-04');

  update public.topics as topic
  set bridge_dilemma_id = dilemma.id
  from public.dilemmas as dilemma
  where dilemma.topic_id = topic.id
    and dilemma.sort_order = (
      select min(sort_order) from public.dilemmas where topic_id = topic.id
    )
    and topic.internal_note = 'dev seed 2026-12-04';
end
$seed$;
