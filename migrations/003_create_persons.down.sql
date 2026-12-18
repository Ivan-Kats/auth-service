BEGIN;

ALTER TABLE users
    ADD COLUMN last_name TEXT NOT NULL DEFAULT '',
    ADD COLUMN first_name TEXT NOT NULL DEFAULT '',
    ADD COLUMN middle_name TEXT NOT NULL DEFAULT '';

UPDATE users AS u
SET last_name = p.last_name,
    first_name = p.first_name,
    middle_name = p.middle_name
FROM persons AS p
WHERE u.id = p.user_id;

DROP TABLE persons;
ALTER TABLE users DROP COLUMN phone;

COMMIT;
