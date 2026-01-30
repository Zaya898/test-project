SELECT
    p.Product_id,
    p.Barcode,
    p.P_name AS [Бүтээгдэхүүний нэр],
    c.Category_name AS [Категори],
    ISNULL(SUM(si.Quantity), 0) AS [Борлуулалтын тоо],
    p.Price AS [Үнэ],
    p.Cost AS [Өртөг]
FROM Product p
LEFT JOIN Category c ON p.Category_id = c.Category_id
LEFT JOIN Sale_item si ON p.Product_id = si.Product_id
LEFT JOIN Sale s
    ON si.Sale_id = s.Sale_id
    AND s.Sale_date >= DATEADD(DAY, -30, GETDATE())
GROUP BY p.Product_id, p.Barcode, p.P_name, c.Category_name, p.Price, p.Cost
HAVING ISNULL(SUM(si.Quantity), 0) < 5
ORDER BY [Борлуулалтын тоо] ASC;