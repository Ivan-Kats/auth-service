BEGIN;

ALTER TABLE users ADD COLUMN phone TEXT NOT NULL DEFAULT '';

CREATE TABLE persons (
    user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    last_name TEXT NOT NULL DEFAULT '',
    first_name TEXT NOT NULL DEFAULT '',
    middle_name TEXT NOT NULL DEFAULT '',
    birth_date DATE
);

-- Preserve the personal data of every existing user.
INSERT INTO persons (user_id, last_name, first_name, middle_name)
SELECT id, last_name, first_name, middle_name FROM users;

-- Synthetic dates and phone numbers for the original test fixtures.
UPDATE persons AS p
SET birth_date = fixture.birth_date
FROM (VALUES
    ('00000000-0000-4000-8000-000000000001'::UUID, DATE '1990-01-15'),
    ('00000000-0000-4000-8000-000000000002'::UUID, DATE '1992-03-20'),
    ('00000000-0000-4000-8000-000000000003'::UUID, DATE '1995-07-10'),
    ('00000000-0000-4000-8000-000000000004'::UUID, DATE '1988-11-05'),
    ('00000000-0000-4000-8000-000000000005'::UUID, DATE '1998-09-25')
) AS fixture(user_id, birth_date)
WHERE p.user_id = fixture.user_id;

UPDATE users AS u
SET phone = fixture.phone
FROM (VALUES
    ('00000000-0000-4000-8000-000000000001'::UUID, '+77010000101'),
    ('00000000-0000-4000-8000-000000000002'::UUID, '+77010000102'),
    ('00000000-0000-4000-8000-000000000003'::UUID, '+77010000103'),
    ('00000000-0000-4000-8000-000000000004'::UUID, '+77010000104'),
    ('00000000-0000-4000-8000-000000000005'::UUID, '+77010000105')
) AS fixture(id, phone)
WHERE u.id = fixture.id;

ALTER TABLE users
    DROP COLUMN last_name,
    DROP COLUMN first_name,
    DROP COLUMN middle_name;

COMMIT;
