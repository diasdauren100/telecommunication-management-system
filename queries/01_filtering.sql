-- 1. Белсенді абоненттер
SELECT subscriber_id, full_name, city FROM subscribers WHERE status='active' AND city='Almaty' ORDER BY subscriber_id;

-- 2. Қалалар тізімі
SELECT DISTINCT city FROM subscribers ORDER BY city;

-- 3. Тариф бағасы аралығы
SELECT name, monthly_fee FROM tariffs WHERE monthly_fee BETWEEN 3000 AND 10000 ORDER BY monthly_fee;

-- 4. Екі қала
SELECT subscriber_id, city FROM subscribers WHERE city IN ('Astana','Shymkent') AND NOT status='inactive' LIMIT 8;

-- 5. Аты бойынша іздеу
SELECT subscriber_id, full_name FROM subscribers WHERE full_name LIKE 'Subscriber 1%' ORDER BY full_name;

-- 6. Ашық немесе төлем шағымы
SELECT complaint_id, subject, status FROM complaints WHERE status='open' OR subject='Billing question';

-- 7. Ең қымбат тарифтер
SELECT name, monthly_fee FROM tariffs ORDER BY monthly_fee DESC LIMIT 3;

-- 8. Трафикті сүзу
SELECT usage_id, subscription_id, mb FROM internet_usage WHERE mb>2000 AND used_at BETWEEN '2026-11-01' AND '2026-11-30' ORDER BY mb DESC LIMIT 10;
