-- 1. Абонент саны
SELECT COUNT(*) AS subscribers FROM subscribers;

-- 2. Шоттардың жалпы сомасы
SELECT SUM(amount) AS billed_kzt FROM invoices;

-- 3. Орташа тариф құны
SELECT ROUND(AVG(monthly_fee),2) AS avg_fee FROM tariffs;

-- 4. Минималды төлем
SELECT MIN(amount) AS min_payment FROM payments;

-- 5. Максималды трафик
SELECT MAX(mb) AS max_mb FROM internet_usage;
