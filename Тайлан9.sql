SELECT
    p.P_name AS [Бүтээгдэхүүн],
    SUM(si.Quantity) AS [Нийт тоо],
    SUM(si.Quantity * si.Unit_price) AS [Нийт борлуулалт],
    SUM(si.Quantity * p.Cost) AS [Нийт өртөг],
    SUM(si.Quantity * si.Unit_price) - SUM(si.Quantity * p.Cost) AS [Ашиг]
FROM Sale_item si
INNER JOIN Product p ON si.Product_id = p.Product_id
GROUP BY p.P_name
ORDER BY [Ашиг] DESC;
