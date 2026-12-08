-- 1. ARPU: есептелген қызмет табысы / белсенді абонент
SELECT ROUND(SUM(i.amount)*1.0/NULLIF(COUNT(DISTINCT a.subscriber_id),0),2) AS arpu_kzt FROM invoices i JOIN subscriptions s ON i.subscription_id=s.subscription_id JOIN sim_cards c ON s.sim_id=c.sim_id JOIN subscribers a ON c.subscriber_id=a.subscriber_id WHERE i.billing_month='2026-11-01' AND a.status='active';

-- 2. Танымал тарифтер
SELECT t.name, COUNT(DISTINCT c.subscriber_id) AS subscribers FROM tariffs t JOIN subscriptions s ON t.tariff_id=s.tariff_id JOIN sim_cards c ON c.sim_id=s.sim_id GROUP BY t.name ORDER BY subscribers DESC,t.name;

-- 3. Ең көп GB тұтынушылар
SELECT a.full_name, ROUND(SUM(u.mb)/1024.0,2) AS total_gb FROM internet_usage u JOIN subscriptions s ON u.subscription_id=s.subscription_id JOIN sim_cards c ON s.sim_id=c.sim_id JOIN subscribers a ON c.subscriber_id=a.subscriber_id WHERE u.used_at BETWEEN '2026-11-01' AND '2026-11-30' GROUP BY a.subscriber_id,a.full_name ORDER BY total_gb DESC LIMIT 5;

-- 4. Төлем және дебиторлық берешек
SELECT SUM(i.amount) AS billed, SUM(COALESCE(p.paid,0)) AS paid, SUM(i.amount-COALESCE(p.paid,0)) AS outstanding FROM invoices i LEFT JOIN (SELECT invoice_id,SUM(amount) AS paid FROM payments GROUP BY invoice_id) p ON i.invoice_id=p.invoice_id WHERE i.billing_month='2026-11-01';
