BEGIN;

ALTER TABLE users
    ADD COLUMN last_name TEXT NOT NULL DEFAULT '',
    ADD COLUMN first_name TEXT NOT NULL DEFAULT '',
    ADD COLUMN middle_name TEXT NOT NULL DEFAULT '';

UPDATE users AS u
SET last_name = p.last_name,
    first_name = p.first_name,
    middle_name = p.middle_name
FROM (VALUES
    ('00000000-0000-4000-8000-000000000001'::UUID, 'Иванов', 'Иван', 'Иванович'),
    ('00000000-0000-4000-8000-000000000002'::UUID, 'Петров', 'Пётр', 'Петрович'),
    ('00000000-0000-4000-8000-000000000003'::UUID, 'Сидорова', 'Анна', 'Сергеевна'),
    ('00000000-0000-4000-8000-000000000004'::UUID, 'Смирнов', 'Алексей', 'Дмитриевич'),
    ('00000000-0000-4000-8000-000000000005'::UUID, 'Кузнецова', 'Мария', 'Андреевна')
) AS p(id, last_name, first_name, middle_name)
WHERE u.id = p.id;

COMMIT;
