SELECT
    s.payment AS [Төлбөрийн хэлбэр],
    COUNT(s.Sale_id) AS [Гүйлгээний тоо],
    SUM(s.Total_amount) AS [Нийт дүн],
    AVG(s.Total_amount) AS [Дундаж дүн],
    CAST(
       COUNT(s.Sale_id) * 100.0 /
       SUM(COUNT(s.Sale_id)) OVER()
       AS DECIMAL(5, 2)
    ) AS [Хувь]
FROM Sale s
GROUP BY s.payment
ORDER BY [Нийт дүн] DESC;
