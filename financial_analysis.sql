-- =====================================
-- 1. Sample Data Preview
-- =====================================
SELECT * 
FROM transactions
LIMIT 10;

-- =====================================
-- 2. Total Number of Transactions
-- =====================================
SELECT COUNT(*) AS total_transactions
FROM transactions;

-- =====================================
-- 3. Transaction Type Distribution
-- =====================================
SELECT type, COUNT(*) AS total_transactions
FROM transactions
GROUP BY type
ORDER BY total_transactions DESC;

-- =====================================
-- 4. Total Amount by Transaction Type
-- =====================================
SELECT type, SUM(amount) AS total_amount
FROM transactions
GROUP BY type
ORDER BY total_amount DESC;

-- =====================================
-- 5. Transaction Trend Over Time
-- =====================================
SELECT step, SUM(amount) AS total_amount
FROM transactions
GROUP BY step
ORDER BY step;

-- =====================================
-- 6. Fraud vs Non-Fraud Transaction Count
-- =====================================
SELECT isFraud, COUNT(*) AS total_transactions
FROM transactions
GROUP BY isFraud;

-- =====================================
-- 7. Fraud Rate
-- =====================================
SELECT 
    ROUND(COUNT(CASE WHEN isFraud = 1 THEN 1 END) * 100.0 / COUNT(*), 4) AS fraud_rate_percent
FROM transactions;

-- =====================================
-- 8. Fraud vs Non-Fraud Transaction Amount
-- =====================================
SELECT isFraud, SUM(amount) AS total_amount
FROM transactions
GROUP BY isFraud;

-- =====================================
-- 9. Fraud Cases by Transaction Type
-- =====================================
SELECT type, COUNT(*) AS fraud_cases
FROM transactions
WHERE isFraud = 1
GROUP BY type
ORDER BY fraud_cases DESC;

-- =====================================
-- 10. Top 10 Highest-Value Transactions
-- =====================================
SELECT *
FROM transactions
ORDER BY amount DESC
LIMIT 10;