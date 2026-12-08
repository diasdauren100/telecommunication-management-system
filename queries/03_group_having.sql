-- 1. Қала бойынша белсенді абоненттер
SELECT city, COUNT(*) AS total FROM subscribers WHERE status='active' GROUP BY city HAVING COUNT(*)>=5 ORDER BY total DESC, city;

-- 2. Тарифке жазылғандар
SELECT tariff_id, COUNT(*) AS total FROM subscriptions GROUP BY tariff_id HAVING COUNT(*)>=4 ORDER BY total DESC, tariff_id;

-- 3. Трафик көлемі
SELECT subscription_id, SUM(mb) AS total_mb FROM internet_usage WHERE used_at BETWEEN '2026-11-01' AND '2026-11-30' GROUP BY subscription_id HAVING SUM(mb)>10000 ORDER BY total_mb DESC;

-- 4. Төлем арналары
SELECT method, SUM(amount) AS total_kzt FROM payments GROUP BY method HAVING SUM(amount)>10000 ORDER BY total_kzt DESC;

-- 5. Қоңырау ұзақтығы
SELECT subscription_id, SUM(minutes) AS total_minutes FROM calls GROUP BY subscription_id HAVING SUM(minutes)>100 ORDER BY total_minutes DESC;
