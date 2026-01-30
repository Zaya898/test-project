SELECT TOP 10
    p.Product_id,
    p.P_name AS [Бүтээгдэхүүн],
    c.Category_name AS [Категори],
    SUM(si.Quantity) AS [Зарагдсан тоо],
    SUM(si.Quantity * si.Unit_price) AS [Борлуулалтын дүн],
    SUM(si.Quantity * (si.Unit_price - p.Cost)) AS [Ашиг],
    p.Price AS [Үнэ],
    COUNT(DISTINCT s.Sale_id) AS [Гүйлгээний тоо]
FROM Product p
INNER JOIN Category c ON p.Category_id = c.Category_id
INNER JOIN Sale_item si ON p.Product_id = si.Product_id
INNER JOIN Sale s ON si.Sale_id = s.Sale_id
GROUP BY 
    p.Product_id, 
    p.P_name, 
    c.Category_name, 
    p.Price
ORDER BY [Зарагдсан тоо] DESC;
