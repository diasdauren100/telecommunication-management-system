-- 1. Баға санаты
SELECT name, monthly_fee, CASE WHEN monthly_fee<4000 THEN 'Budget' WHEN monthly_fee<8000 THEN 'Standard' ELSE 'Premium' END AS segment FROM tariffs;

-- 2. Шот күйі
SELECT i.invoice_id, i.amount, COALESCE(SUM(p.amount),0) AS paid, CASE WHEN COALESCE(SUM(p.amount),0)>=i.amount THEN 'Paid' WHEN COALESCE(SUM(p.amount),0)>0 THEN 'Partial' ELSE 'Unpaid' END AS status FROM invoices i LEFT JOIN payments p ON i.invoice_id=p.invoice_id GROUP BY i.invoice_id,i.amount ORDER BY i.invoice_id;

-- 3. Трафик деңгейі
SELECT subscription_id, SUM(mb) AS total_mb, CASE WHEN SUM(mb)>30000 THEN 'Heavy' WHEN SUM(mb)>10000 THEN 'Medium' ELSE 'Light' END AS segment FROM internet_usage GROUP BY subscription_id ORDER BY total_mb DESC;

-- 4. Бонус минут
SELECT subscription_id, remaining_minutes, CASE WHEN remaining_minutes<100 THEN 50 ELSE 0 END AS proposed_bonus FROM subscriptions ORDER BY subscription_id;
