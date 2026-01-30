SELECT
    YEAR(s.Sale_date) AS [Жил],
    MONTH(s.Sale_date) AS [Сар],
    FORMAT(s.Sale_date, 'yyyy-MM') AS [Он/Сар],
    COUNT(DISTINCT s.Sale_id) AS [Борлуулалтын тоо],
    SUM(s.Total_amount) AS [Нийт дүн],
    SUM(si.Quantity * (si.Unit_price - p.Cost)) AS [Нийт ашиг],
    AVG(s.Total_amount) AS [Дундаж чек],
    SUM(si.Quantity) AS [Зарагдсан бараа]
FROM Sale s
INNER JOIN Sale_item si ON s.Sale_id = si.Sale_id
INNER JOIN Product p ON si.Product_id = p.Product_id
GROUP BY 
    YEAR(s.Sale_date), 
    MONTH(s.Sale_date), 
    FORMAT(s.Sale_date, 'yyyy-MM')
ORDER BY 
    [Жил] DESC, 
    [Сар] DESC;
