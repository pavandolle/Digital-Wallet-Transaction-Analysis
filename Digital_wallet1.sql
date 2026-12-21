show databases;
CREATE DATABASE digital_wallet;
USE digital_wallet;
CREATE TABLE transactions (
    idx INT,
    transaction_id VARCHAR(50),
    user_id VARCHAR(50),
    transaction_date DATE,
    transaction_time TIME,
    product_category VARCHAR(100),
    product_name VARCHAR(100),
    merchant_name VARCHAR(100),
    product_amount DECIMAL(10,2),
    transaction_fee DECIMAL(10,2),
    cashback DECIMAL(10,2),
    loyalty_points INT,
    payment_method VARCHAR(50),
    transaction_status VARCHAR(30),
    merchant_id VARCHAR(50),
    device_type VARCHAR(50),
    location VARCHAR(100)
);
DESCRIBE transactions;
SELECT * FROM transactions;
SELECT COUNT(*) FROM transactions;
SELECT COUNT(*) AS total_records
FROM transactions;
SELECT *
FROM transactions
LIMIT 5;
DESCRIBE transaction;
SELECT
    SUM(idx IS NULL) AS idx_nulls,
    SUM(transaction_id IS NULL) AS transaction_id_nulls,
    SUM(user_id IS NULL) AS user_id_nulls,
    SUM(transaction_date IS NULL) AS date_nulls,
    SUM(transaction_time IS NULL) AS time_nulls,
    SUM(product_category IS NULL) AS category_nulls,
    SUM(product_name IS NULL) AS product_name_nulls,
    SUM(merchant_name IS NULL) AS merchant_name_nulls,
    SUM(product_amount IS NULL) AS amount_nulls,
    SUM(transaction_fee IS NULL) AS fee_nulls,
    SUM(cashback IS NULL) AS cashback_nulls,
    SUM(loyalty_points IS NULL) AS points_nulls,
    SUM(payment_method IS NULL) AS payment_method_nulls,
    SUM(transaction_status IS NULL) AS status_nulls,
    SUM(merchant_id IS NULL) AS merchant_id_nulls,
    SUM(device_type IS NULL) AS device_nulls,
    SUM(location IS NULL) AS location_nulls
FROM transactions;
SELECT transaction_id, COUNT(*) AS duplicate_count
FROM transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;
SELECT 
    MIN(transaction_date) AS first_transaction,
    MAX(transaction_date) AS last_transaction
FROM transactions;
SELECT COUNT(transaction_id) AS total_transactions
FROM transactions;
SELECT SUM(product_amount) AS total_transaction_amount
FROM transactions;
SELECT AVG(product_amount) AS average_transaction__amount
FROM transactions;
SELECT
    COUNT(transaction_id) AS total_transactions,
    SUM(product_amount) AS total_amount,
    AVG(product_amount) AS average_amount,
    MIN(product_amount) AS minimum_amount,
    MAX(product_amount) AS maximum_amount
FROM transactions;
SELECT
    ROUND(AVG(product_amount), 2) AS average_transaction_amount
FROM transactions;
SELECT
    transaction_status,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY transaction_status
ORDER BY total_transactions DESC;
SELECT
    transaction_status,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY transaction_status
ORDER BY total_amount DESC;
SELECT
    payment_method,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY payment_method
ORDER BY total_transactions DESC;
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY payment_method
ORDER BY total_amount DESC;
SELECT
    payment_method,
    transaction_status,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount
FROM transactions
GROUP BY payment_method, transaction_status
ORDER BY payment_method, total_transactions DESC;
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(transaction_status = 'Successful') AS successful_transactions,
    SUM(transaction_status = 'Failed') AS failed_transactions,
    SUM(transaction_status = 'Pending') AS pending_transactions,
    ROUND(
        SUM(transaction_status = 'Successful') * 100.0 / COUNT(*),
        2
    ) AS success_rate
FROM transactions
GROUP BY payment_method
ORDER BY success_rate DESC;
SELECT
    product_category,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY product_category
ORDER BY total_transactions DESC;
SELECT
    product_category,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY product_category
ORDER BY total_amount DESC;
SELECT
    product_category,
    transaction_status,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY product_category, transaction_status
ORDER BY product_category, total_transactions DESC;
SELECT
    product_category,
    COUNT(*) AS total_transactions,
    SUM(transaction_status = 'Successful') AS successful_transactions,
    SUM(transaction_status = 'Failed') AS failed_transactions,
    SUM(transaction_status = 'Pending') AS pending_transactions,
    ROUND(
        SUM(transaction_status = 'Successful') * 100.0 / COUNT(*),
        2
    ) AS success_rate
FROM transactions
GROUP BY product_category
ORDER BY success_rate DESC;
SELECT
    product_category,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY product_category
ORDER BY total_amount DESC;
SELECT
    merchant_name,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY merchant_name
ORDER BY total_transactions DESC;
SELECT
    merchant_name,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY merchant_name
ORDER BY total_amount DESC;
SELECT
    merchant_name,
    COUNT(*) AS total_transactions,
    SUM(transaction_status = 'Successful') AS successful_transactions,
    SUM(transaction_status = 'Failed') AS failed_transactions,
    SUM(transaction_status = 'Pending') AS pending_transactions,
    ROUND(
        SUM(transaction_status = 'Successful') * 100.0 / COUNT(*),
        2
    ) AS success_rate
FROM transactions
GROUP BY merchant_name
ORDER BY success_rate DESC;
SELECT
    merchant_name,
    payment_method,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount
FROM transactions
GROUP BY merchant_name, payment_method
ORDER BY merchant_name, total_transactions DESC;

SELECT
    transaction_date,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount
FROM transactions
GROUP BY transaction_date
ORDER BY transaction_date;
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY transaction_month;
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
    transaction_status,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount
FROM transactions
GROUP BY
    DATE_FORMAT(transaction_date, '%Y-%m'),
    transaction_status
ORDER BY
    transaction_month,
    transaction_status;
    SELECT
    DAYNAME(transaction_date) AS day_of_week,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY DAYOFWEEK(transaction_date), DAYNAME(transaction_date)
ORDER BY DAYOFWEEK(transaction_date);
SELECT transaction_time
FROM transactions
LIMIT 10;
SELECT transaction_date, transaction_time
FROM transactions
LIMIT 10;

DESCRIBE transactions;
TRUNCATE TABLE transactions;
SELECT COUNT(*) AS total_records
FROM transactions;
SELECT COUNT(transaction_time) AS time_records
FROM transactions;
SELECT transaction_date, transaction_time
FROM transactions
LIMIT 10;

SELECT
    HOUR(transaction_time) AS transaction_hour,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY HOUR(transaction_time)
ORDER BY transaction_hour;
SELECT
    HOUR(transaction_time) AS transaction_hour,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount
FROM transactions
GROUP BY HOUR(transaction_time)
ORDER BY total_transactions DESC
LIMIT 5;

SELECT
    user_id,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY user_id
ORDER BY total_transactions DESC;

SELECT
    user_id,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount
FROM transactions
GROUP BY user_id
ORDER BY total_amount DESC
LIMIT 10;

SELECT
    user_id,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY user_id
ORDER BY total_transactions DESC
LIMIT 10;

SELECT
    merchant_name,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY merchant_name
ORDER BY total_transactions DESC
LIMIT 10;

SELECT
    merchant_name,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY merchant_name
ORDER BY total_amount DESC
LIMIT 10;

SELECT
    product_category,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY product_category
ORDER BY total_transactions DESC
LIMIT 10;

SELECT
    product_category,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY product_category
ORDER BY total_amount DESC
LIMIT 10;

SELECT
    transaction_status,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY transaction_status
ORDER BY total_transactions DESC;

SELECT
    COUNT(*) AS total_transactions,
    SUM(CASE
        WHEN transaction_status = 'Failed' THEN 1
        ELSE 0
    END) AS failed_transactions,
    ROUND(
        SUM(CASE
            WHEN transaction_status = 'Failed' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS failure_rate_percentage
FROM transactions;


SELECT
    COUNT(*) AS total_transactions,
    SUM(CASE
        WHEN transaction_status = 'Successful' THEN 1
        ELSE 0
    END) AS successful_transactions,
    ROUND(
        SUM(CASE
            WHEN transaction_status = 'Successful' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS success_rate_percentage
FROM transactions;

SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY payment_method
ORDER BY total_transactions DESC;

SELECT
    payment_method,
    transaction_status,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount
FROM transactions
GROUP BY payment_method, transaction_status
ORDER BY payment_method, total_transactions DESC;

SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END) AS failed_transactions,
    ROUND(
        SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS failure_rate_percentage
FROM transactions
GROUP BY payment_method
ORDER BY failure_rate_percentage DESC;

SELECT
    transaction_date,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY transaction_date
ORDER BY transaction_date;

SELECT
    transaction_date,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount
FROM transactions
GROUP BY transaction_date
ORDER BY total_transactions DESC
LIMIT 10;

SELECT
    transaction_date,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount
FROM transactions
GROUP BY transaction_date
ORDER BY total_amount DESC
LIMIT 10;

SELECT
    YEAR(transaction_date) AS transaction_year,
    MONTH(transaction_date) AS transaction_month,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount,
    ROUND(AVG(product_amount), 2) AS average_amount
FROM transactions
GROUP BY
    YEAR(transaction_date),
    MONTH(transaction_date)
ORDER BY
    transaction_year,
    transaction_month;
    
SELECT
    YEAR(transaction_date) AS transaction_year,
    MONTH(transaction_date) AS transaction_month,
    transaction_status,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount
FROM transactions
GROUP BY
    YEAR(transaction_date),
    MONTH(transaction_date),
    transaction_status
ORDER BY
    transaction_year,
    transaction_month,
    transaction_status;
    
SELECT
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_transaction_amount,
    ROUND(AVG(product_amount), 2) AS average_transaction_amount,
    ROUND(MIN(product_amount), 2) AS minimum_transaction,
    ROUND(MAX(product_amount), 2) AS maximum_transaction,
    SUM(CASE WHEN transaction_status = 'Successful' THEN 1 ELSE 0 END) AS successful_transactions,
    SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END) AS failed_transactions,
    SUM(CASE WHEN transaction_status = 'Pending' THEN 1 ELSE 0 END) AS pending_transactions
FROM transactions;

SELECT
    product_category,
    COUNT(*) AS total_transactions,
    ROUND(SUM(product_amount), 2) AS total_amount
FROM transactions
GROUP BY product_category
ORDER BY total_amount DESC
LIMIT 1;

SELECT
    payment_method,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY payment_method
ORDER BY total_transactions DESC
LIMIT 1;
SELECT
    user_id,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY user_id
ORDER BY total_transactions DESC
LIMIT 1;

SELECT
    merchant_name,
    ROUND(SUM(product_amount), 2) AS total_amount
FROM transactions
GROUP BY merchant_name
ORDER BY total_amount DESC
LIMIT 1;

SELECT
    HOUR(transaction_time) AS transaction_hour,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY HOUR(transaction_time)
ORDER BY total_transactions DESC
LIMIT 1;


SELECT user, host, plugin
FROM mysql.user
WHERE user = 'root';


USE digital_wallet;
DESCRIBE transactions;

#new added transaction test

INSERT INTO transactions
(
    transaction_id,
    user_id,
    transaction_date,
    transaction_time,
    product_category,
    product_name,
    merchant_name,
    product_amount,
    transaction_fee,
    cashback,
    loyalty_points,
    payment_method,
    transaction_status,
    merchant_id,
    device_type,
    location
)
VALUES
(
    'TEST001',
    'USER_TEST',
    CURDATE(),
    CURTIME(),
    'Online Shopping',
    'Test Product',
    'Test Merchant',
    1000.00,
    10.00,
    20.00,
    100,
    'UPI',
    'Successful',
    'MERCHANT_TEST',
    'Mobile',
    'Pune'
);
SELECT *
FROM transactions
WHERE transaction_id = 'TEST001';
DELETE FROM transactions
WHERE transaction_id = 'TEST001';
SET SQL_SAFE_UPDATES = 0;
DELETE FROM transactions
WHERE transaction_id = 'TEST001';
SELECT *
FROM transactions
WHERE transaction_id = 'TEST001';
SET SQL_SAFE_UPDATES = 1;


SELECT *
FROM transactions
ORDER BY transaction_date DESC, transaction_time DESC
LIMIT 5;