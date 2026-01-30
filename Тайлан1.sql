SELECT
    S.Sale_date AS [Огноо],
    B.b_name AS [Салбар],
    E.E_name AS [Кассчин],
    COUNT(DISTINCT S.Sale_id) AS [Борлуулалтын тоо],
    SUM(S.Total_amount) AS [Нийт дүн],
    AVG(S.Total_amount) AS [Дундаж чек],
    MIN(S.Total_amount) AS [Min чек],
    MAX(S.Total_amount) AS [Max чек],
    SUM(CASE WHEN S.payment = N'Бэлэн' THEN S.Total_amount ELSE 0 END) AS [Бэлэн мөнгө],
    SUM(CASE WHEN S.payment = N'Карт' THEN S.Total_amount ELSE 0 END) AS [Картаар],
    SUM(CASE WHEN S.payment = N'QPay' THEN S.Total_amount ELSE 0 END) AS [QPay]
FROM Sale S
INNER JOIN Branch B ON S.branch_id = B.branch_id
INNER JOIN Employee E ON S.E_id = E.E_id
WHERE S.Sale_date = '2024-11-01'  -- Өдрийг тохируулна
GROUP BY S.Sale_date, B.b_name, E.E_name
ORDER BY [Нийт дүн] DESC;
