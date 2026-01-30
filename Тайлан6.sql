SELECT
    b.branch_id,
    b.b_name AS [Салбар],
    b.b_address AS [Хаяг],
    b.manager_name AS [Менежер],
    COUNT(DISTINCT e.E_id) AS [Ажилтны тоо],

    (SELECT COUNT(*) 
     FROM Sale s2
     WHERE s2.branch_id = b.branch_id) AS [Гүйлгээний тоо],

    (SELECT ISNULL(SUM(s2.Total_amount),0)
     FROM Sale s2
     WHERE s2.branch_id = b.branch_id) AS [Нийт борлуулалт],

    ISNULL(SUM(si.Quantity * (si.Unit_price - p.Cost)),0) AS [Нийт ашиг],

    (SELECT ISNULL(AVG(s2.Total_amount),0)
     FROM Sale s2
     WHERE s2.branch_id = b.branch_id) AS [Дундаж чек],

    ISNULL(SUM(si.Quantity),0) AS [Зарагдсан бараа],

    CASE 
        WHEN COUNT(DISTINCT e.E_id) > 0 
        THEN (SELECT ISNULL(SUM(s2.Total_amount),0) 
              FROM Sale s2 
              WHERE s2.branch_id = b.branch_id) / COUNT(DISTINCT e.E_id)
        ELSE 0 END AS [Ажилтан тутамд борлуулалт]
FROM Branch b
LEFT JOIN Employee e ON b.branch_id = e.branch_id
LEFT JOIN Sale s ON b.branch_id = s.branch_id
LEFT JOIN Sale_item si ON s.Sale_id = si.Sale_id
LEFT JOIN Product p ON si.Product_id = p.Product_id
GROUP BY 
    b.branch_id, 
    b.b_name, 
    b.b_address, 
    b.manager_name
ORDER BY [Нийт борлуулалт] DESC;
