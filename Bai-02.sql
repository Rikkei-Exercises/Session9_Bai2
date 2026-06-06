create schema bai_02;

CREATE TABLE bai_02.Users (
    user_id SERIAL PRIMARY KEY,
    email VARCHAR(255),
    username VARCHAR(100)
);

INSERT INTO Users(email, username)
VALUES
    ('example@example.com', 'user1'),
    ('test@gmail.com', 'user2'),
    ('admin@yahoo.com', 'user3'),
    ('john@gmail.com', 'user4'),
    ('alice@gmail.com', 'user5');

EXPLAIN
SELECT *
FROM Users
WHERE email = 'example@example.com';
/* kết quả : Seq Scan on users  (cost=0.00..11.25 rows=1 width=738)
                Filter: ((email)::text = 'example@example.com'::text)  */

CREATE INDEX idx_users_email_hash
ON Users USING HASH(email);

EXPLAIN
SELECT *
FROM Users
WHERE email = 'example@example.com';