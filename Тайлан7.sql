SELECT
    c.Category_name AS [Категори],
    COUNT(DISTINCT p.Product_id) AS [Бүтээгдэхүүний тоо],
    ISNULL(SUM(si.Quantity), 0) AS [Зарагдсан тоо],
    ISNULL(SUM(si.Quantity * si.Unit_price), 0) AS [Борлуулалтын дүн],
    ISNULL(SUM(si.Quantity * (si.Unit_price - p.Cost)), 0) AS [Ашиг],
    AVG(si.Unit_price) AS [Дундаж үнэ],
    CASE
      WHEN SUM(SUM(si.Quantity * si.Unit_price)) OVER() > 0
      THEN CAST(
       SUM(si.Quantity * si.Unit_price) * 100.0 /
       SUM(SUM(si.Quantity * si.Unit_price)) OVER()
       AS DECIMAL(5,2)
       ) ELSE 0 END AS [Борлуулалтын хувь]
FROM Category c
LEFT JOIN Product p ON c.Category_id = p.Category_id
LEFT JOIN Sale_item si ON p.Product_id = si.Product_id
LEFT JOIN Sale s ON si.Sale_id = s.Sale_id
GROUP BY c.Category_name
ORDER BY [Борлуулалтын дүн] DESC;
