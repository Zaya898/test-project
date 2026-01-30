IF OBJECT_ID('sp_InsertSale', 'P') IS NOT NULL
    DROP PROCEDURE sp_InsertSale;
GO

CREATE PROCEDURE sp_InsertSale
    @E_id INT,
    @Branch_id INT,
    @Payment NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    
    BEGIN TRANSACTION;

    BEGIN TRY
    
        INSERT INTO Sale (Sale_date, Total_amount, E_id, branch_id, payment)
        VALUES (GETDATE(), 0, @E_id, @Branch_id, @Payment);

        DECLARE @NewSaleId INT = SCOPE_IDENTITY();

        INSERT INTO Sale_item (Sale_id, Product_id, Quantity, Unit_price)
        VALUES 
            (@NewSaleId, 1, 2, 50000),
            (@NewSaleId, 2, 1, 50000);

        UPDATE Sale
        SET Total_amount = (
            SELECT SUM(Quantity * Unit_price)
            FROM Sale_item
            WHERE Sale_id = @NewSaleId
        )
        WHERE Sale_id = @NewSaleId;

        COMMIT TRANSACTION;

        PRINT N'Борлуулалт амжилттай бүртгэгдлээ!';
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;

        PRINT N'Алдаа гарлаа! Бүх өөрчлөлтийг буцаалаа.';
        PRINT ERROR_MESSAGE();
    END CATCH
END;
GO

EXEC sp_InsertSale
    @E_id = 1,         
    @Branch_id = 1,     
    @Payment = N'Бэлэн'; 
