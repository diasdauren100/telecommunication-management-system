BEGIN;
CREATE TABLE demo_temp(id INTEGER PRIMARY KEY);
-- UPDATE 1: шағымды жабу
UPDATE complaints SET status='closed' WHERE complaint_id=3;
-- UPDATE 2: тариф атауын өзгерту
UPDATE tariffs SET name='Start Plus' WHERE tariff_id=1;
-- DELETE: тест шағымын өшіру
DELETE FROM complaints WHERE complaint_id=6;
-- ALTER 1: email өрісі
ALTER TABLE subscribers ADD COLUMN email VARCHAR(100);
-- ALTER 2: ескерту өрісі
ALTER TABLE complaints ADD COLUMN note VARCHAR(200);
-- DROP: уақытша кесте
DROP TABLE demo_temp;
ROLLBACK;
