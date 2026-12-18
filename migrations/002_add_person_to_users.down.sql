BEGIN;

ALTER TABLE users
    DROP COLUMN middle_name,
    DROP COLUMN first_name,
    DROP COLUMN last_name;

COMMIT;
