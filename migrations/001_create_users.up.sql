BEGIN;

CREATE TABLE users (
    id UUID PRIMARY KEY,
    email TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('Active', 'Ban', 'Stop')),
    role TEXT NOT NULL
);

-- Test fixtures only: password contains the SHA-256 hash of 'TestPassword123!'.
INSERT INTO users (id, email, password, status, role) VALUES
    ('00000000-0000-4000-8000-000000000001', 'tester1@example.com', 'ffc121a2210958bf74e5a874668f3d978d24b6a8241496ccff3c0ea245e4f126', 'Active', 'Tester'),
    ('00000000-0000-4000-8000-000000000002', 'tester2@example.com', 'ffc121a2210958bf74e5a874668f3d978d24b6a8241496ccff3c0ea245e4f126', 'Ban', 'Tester'),
    ('00000000-0000-4000-8000-000000000003', 'tester3@example.com', 'ffc121a2210958bf74e5a874668f3d978d24b6a8241496ccff3c0ea245e4f126', 'Stop', 'Tester'),
    ('00000000-0000-4000-8000-000000000004', 'tester4@example.com', 'ffc121a2210958bf74e5a874668f3d978d24b6a8241496ccff3c0ea245e4f126', 'Active', 'Tester'),
    ('00000000-0000-4000-8000-000000000005', 'tester5@example.com', 'ffc121a2210958bf74e5a874668f3d978d24b6a8241496ccff3c0ea245e4f126', 'Stop', 'Tester');

COMMIT;
