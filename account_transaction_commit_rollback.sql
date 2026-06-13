CREATE DATABASE banking_db;

\c banking_db;

CREATE SCHEMA banking;

SET search_path TO banking;

-- Xóa bảng nếu chạy lại
DROP TABLE IF EXISTS accounts;


-- TẠO BẢNG ACCOUNTS


CREATE TABLE accounts (
                          account_id SERIAL PRIMARY KEY,
                          account_name VARCHAR(50) NOT NULL,
                          balance NUMERIC(12,2) NOT NULL CHECK (balance >= 0)
);


-- THÊM DỮ LIỆU MẪU


INSERT INTO accounts(account_name, balance)
VALUES
    ('Nguyen Van A', 5000.00),
    ('Tran Thi B', 3000.00);

-- Kiểm tra dữ liệu ban đầu
SELECT account_id,
       account_name,
       balance
FROM accounts
ORDER BY account_id;


--  GIAO DỊCH HỢP LỆ (COMMIT)
-- Chuyển 1000 từ A sang B


BEGIN;

UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1
  AND balance >= 1000;

UPDATE accounts
SET balance = balance + 1000
WHERE account_id = 2;

COMMIT;

-- Kiểm tra sau COMMIT
SELECT account_id,
       account_name,
       balance
FROM accounts
ORDER BY account_id;

-- Kết quả:
-- A: 4000
-- B: 4000


-- ĐƯA DỮ LIỆU VỀ BAN ĐẦU


UPDATE accounts
SET balance = 5000
WHERE account_id = 1;

UPDATE accounts
SET balance = 3000
WHERE account_id = 2;

SELECT account_id,
       account_name,
       balance
FROM accounts
ORDER BY account_id;

-- GIAO DỊCH KHÔNG HỢP LỆ (ROLLBACK)
-- A chỉ có 5000 nhưng chuyển 10000

BEGIN;

UPDATE accounts
SET balance = balance - 10000
WHERE account_id = 1
  AND balance >= 10000;

UPDATE accounts
SET balance = balance + 10000
WHERE account_id = 2;

ROLLBACK;

-- Kiểm tra sau ROLLBACK
SELECT account_id,
       account_name,
       balance
FROM accounts
ORDER BY account_id;

-- Kết quả:
-- A vẫn 5000
-- B vẫn 3000