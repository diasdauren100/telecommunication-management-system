-- 1. Абонент және SIM
SELECT s.full_name, c.phone FROM subscribers s INNER JOIN sim_cards c ON s.subscriber_id=c.subscriber_id ORDER BY s.subscriber_id;

-- 2. SIM жоқ абоненттер
SELECT s.full_name, c.phone FROM subscribers s LEFT JOIN sim_cards c ON s.subscriber_id=c.subscriber_id WHERE c.sim_id IS NULL;

-- 3. Барлық тарифтер
SELECT t.name, COUNT(s.subscription_id) AS total FROM subscriptions s RIGHT JOIN tariffs t ON s.tariff_id=t.tariff_id GROUP BY t.name ORDER BY total DESC,t.name;

-- 4. Шот және төлем
SELECT i.invoice_id, i.amount AS billed, p.amount AS paid FROM invoices i FULL OUTER JOIN payments p ON i.invoice_id=p.invoice_id ORDER BY i.invoice_id;

-- 5. Абонент тарифі (4 кесте)
SELECT a.full_name, c.phone, t.name FROM subscribers a JOIN sim_cards c ON a.subscriber_id=c.subscriber_id JOIN subscriptions s ON c.sim_id=s.sim_id JOIN tariffs t ON s.tariff_id=t.tariff_id ORDER BY a.subscriber_id;

-- 6. Шағым және қызметкер (3 кесте)
SELECT s.full_name, c.subject, e.full_name AS employee FROM complaints c JOIN subscribers s ON c.subscriber_id=s.subscriber_id LEFT JOIN employees e ON c.employee_id=e.employee_id ORDER BY c.complaint_id;

-- 7. Қосымша пакеттер
SELECT s.subscription_id, p.name, p.price FROM subscriber_packages sp JOIN service_packages p ON sp.package_id=p.package_id JOIN subscriptions s ON sp.subscription_id=s.subscription_id ORDER BY s.subscription_id;

-- 8. Қалалардың біріккен тізімі
SELECT city FROM subscribers UNION SELECT city FROM branches ORDER BY city;

-- 9. Филиал қызметкерлері
SELECT b.name, e.full_name FROM branches b JOIN employees e ON b.branch_id=e.branch_id ORDER BY b.branch_id,e.employee_id;
