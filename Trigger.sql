USE CUmongolia;
GO


CREATE TRIGGER trg_SimpleDailySales
ON Sale
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE d
    SET d.Total_amount = d.Total_amount + i.Total_amount
    FROM Daily_Sales_Report d
    JOIN (
        SELECT Sale_date, branch_id, SUM(Total_amount) AS Total_amount
        FROM inserted
        GROUP BY Sale_date, branch_id
    ) i
      ON d.Sale_date = i.Sale_date
     AND d.branch_id = i.branch_id;

    INSERT INTO Daily_Sales_Report (Sale_date, branch_id, Total_amount)
    SELECT i.Sale_date, i.branch_id, i.Total_amount
    FROM (
        SELECT Sale_date, branch_id, SUM(Total_amount) AS Total_amount
        FROM inserted
        GROUP BY Sale_date, branch_id
    ) i
    WHERE NOT EXISTS (
        SELECT 1
        FROM Daily_Sales_Report d
        WHERE d.Sale_date = i.Sale_date
          AND d.branch_id = i.branch_id
    );
END;
GO

SELECT * FROM Daily_Sales_Report
