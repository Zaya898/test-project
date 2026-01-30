SELECT
    p.Product_id,
    p.Barcode AS [Баркод],
    p.P_name AS [Бүтээгдэхүүн],
    c.Category_name AS [Категори],
    ISNULL(SUM(si.Quantity), 0) AS [Зарагдсан тоо],
    p.Price AS [Үнэ],
    p.Cost AS [Өртөг],
    ISNULL(SUM(si.Quantity * si.Unit_price), 0) AS [Борлуулалтын дүн],
    ISNULL(SUM(si.Quantity * (si.Unit_price - p.Cost)), 0) AS [Ашиг],
    COUNT(DISTINCT s.Sale_id) AS [Гүйлгээний тоо],
    CASE   
     WHEN COUNT(DISTINCT s.Sale_id) > 0
       THEN AVG(si.Quantity)
     ELSE 0 END AS [Дундаж тоо/гүйлгээ]
FROM Product p
INNER JOIN Category c ON p.Category_id = c.Category_id
LEFT JOIN Sale_item si ON p.Product_id = si.Product_id
LEFT JOIN Sale s ON si.Sale_id = s.Sale_id
GROUP BY 
  p.Product_id, 
  p.Barcode, 
  p.P_name, 
  c.Category_name, 
  p.Price, 
  p.Cost
ORDER BY [Зарагдсан тоо] DESC;
