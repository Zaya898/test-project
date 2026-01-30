
DELETE FROM Sale
WHERE (Sale_date = '2025-11-01' AND branch_id IN (1,3) AND Total_amount IN (900,400,1500))

DELETE FROM Daily_Sales_Report;


DELETE FROM Sale
WHERE Sale_date IN ('2025-12-17','2025-12-18','2025-12-19');

DELETE FROM Daily_Sales_Report
WHERE Sale_date IN ('2025-12-17','2025-12-18','2025-12-19');



-- Туршилтын олон борлуулалт оруулах(Trigger deer ugugdul nemeh)
INSERT INTO Sale (Sale_date, Total_amount, E_id, branch_id, payment)
VALUES 
-- 2025-12-17 өдөрт
('2025-12-17', 1000, 1, 1, N'Бэлэн'),
('2025-12-17', 500, 2, 1, N'Карт'),
('2025-12-17', 700, 3, 2, N'Бэлэн'),
('2025-12-17', 1200, 4, 2, N'Карт'),

-- 2025-12-18 өдөрт
('2025-12-18', 900, 1, 1, N'Бэлэн'),
('2025-12-18', 400, 2, 1, N'Карт'),
('2025-12-18', 1500, 3, 3, N'Бэлэн'),

-- 2025-12-19 өдөрт
('2025-12-19', 2000, 1, 2, N'Бэлэн'),
('2025-12-19', 300, 2, 2, N'Карт'),
('2025-12-19', 800, 3, 3, N'Бэлэн');
INSERT INTO Sale (Sale_date, Total_amount, E_id, branch_id, payment)
VALUES 
-- 2025-12-17 өдөрт
('2025-12-17', 10, 1, 1, N'Бэлэн'),
('2025-12-17', 50, 2, 1, N'Карт'),
('2025-12-17', 70, 3, 2, N'Бэлэн');



SELECT * FROM Daily_Sales_Report
ORDER BY Sale_date, branch_id;


IF OBJECT_ID('trg_SimpleDailySales', 'TR') IS NOT NULL
    DROP TRIGGER trg_SimpleDailySales;
GO
-- Transaction deer suuld nemseniig ustgah  
SELECT MAX(Sale_id) AS LastSaleId
FROM Sale;
DELETE FROM Sale_item
WHERE Sale_id = (
    SELECT MAX(Sale_id) FROM Sale
);
DELETE FROM Sale
WHERE Sale_id = (
    SELECT MAX(Sale_id) FROM Sale
);

SELECT * FROM Sale;
SELECT * FROM Sale_item;

-- Sale_item хүснэгтээс устгах
DELETE FROM Sale_item
WHERE Sale_item_id IN (62, 63, 64);
