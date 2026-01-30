SELECT
    e.E_id,
    e.E_name AS [Ажилтны нэр],
    e.Role AS [Албан тушаал],
    b.b_name AS [Салбар],
    COUNT(DISTINCT s.Sale_id) AS [Гүйлгээний тоо],
    ISNULL((
        SELECT SUM(s2.Total_amount)
        FROM Sale s2
        WHERE s2.E_id = e.E_id
    ),0) AS [Нийт борлуулалт],

    ISNULL(SUM(si.Quantity * (si.Unit_price - p.Cost)),0) AS [Нийт ашиг],

    ISNULL((
        SELECT AVG(s2.Total_amount)
        FROM Sale s2
        WHERE s2.E_id = e.E_id
    ),0) AS [Дундаж чек],

    ISNULL(SUM(si.Quantity),0) AS [Зарсан бараа],
    CASE
        WHEN SUM(SUM(s.Total_amount)) OVER() > 0
        THEN CAST((
           SELECT SUM(s2.Total_amount)
           FROM Sale s2
           WHERE s2.E_id = e.E_id) * 100.0 /SUM(SUM(s.Total_amount)) OVER()
        AS DECIMAL(5,2))
        ELSE 0
    END AS [Борлуулалтын хувь]
FROM Employee e
LEFT JOIN Branch b ON e.branch_id = b.branch_id
LEFT JOIN Sale s ON e.E_id = s.E_id
LEFT JOIN Sale_item si ON s.Sale_id = si.Sale_id
LEFT JOIN Product p ON si.Product_id = p.Product_id
GROUP BY
    e.E_id,
    e.E_name,
    e.Role,
    b.b_name
ORDER BY [Нийт борлуулалт] DESC;
