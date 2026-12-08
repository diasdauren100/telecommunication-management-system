-- Demonstration only; transaction rolled back. Quota amounts are known to be sufficient for this test.
BEGIN;
-- SIM тіркеу
INSERT INTO sim_cards VALUES (31,29,'+77000000031','TESTICCID000000000031','active');
-- Тариф қосу
INSERT INTO subscriptions VALUES (31,31,1,'2026-12-01',150,10240,50);
-- Абонентті белсендіру
UPDATE subscribers SET status='active' WHERE subscriber_id=29;
-- Тариф тарихын сақтау
INSERT INTO tariff_history VALUES (31,31,1,2,'2026-12-02');
-- Тариф ауыстыру (жаңа цикл)
UPDATE subscriptions SET tariff_id=2, started_at='2026-12-02', remaining_minutes=400, remaining_mb=25600, remaining_sms=100 WHERE subscription_id=31;
-- Минут шегеру
UPDATE subscriptions SET remaining_minutes=remaining_minutes-15 WHERE subscription_id=31 AND remaining_minutes>=15;
-- Қоңырау жазу
INSERT INTO calls VALUES (1001,31,'2026-12-03',15);
-- Трафик шегеру
UPDATE subscriptions SET remaining_mb=remaining_mb-500 WHERE subscription_id=31 AND remaining_mb>=500;
-- Трафик жазу
INSERT INTO internet_usage VALUES (1001,31,'2026-12-03',500);
-- SMS шегеру
UPDATE subscriptions SET remaining_sms=remaining_sms-2 WHERE subscription_id=31 AND remaining_sms>=2;
-- SMS жазу
INSERT INTO sms_usage VALUES (1001,31,'2026-12-03',2);
-- Айлық шот
INSERT INTO invoices (invoice_id,subscription_id,billing_month,amount) SELECT 1000+s.subscription_id,s.subscription_id,'2026-12-01',t.monthly_fee+COALESCE((SELECT SUM(p.price) FROM subscriber_packages sp JOIN service_packages p ON sp.package_id=p.package_id WHERE sp.subscription_id=s.subscription_id AND sp.purchased_at>='2026-12-01' AND sp.purchased_at<'2027-01-01'),0) FROM subscriptions s JOIN tariffs t ON s.tariff_id=t.tariff_id WHERE s.subscription_id=31 AND NOT EXISTS (SELECT 1 FROM invoices i WHERE i.subscription_id=s.subscription_id AND i.billing_month='2026-12-01');
-- Тексеру
SELECT s.subscription_id,s.remaining_minutes,s.remaining_mb,s.remaining_sms,i.amount FROM subscriptions s JOIN invoices i ON s.subscription_id=i.subscription_id WHERE s.subscription_id=31;
ROLLBACK;
