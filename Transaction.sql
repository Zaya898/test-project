BEGIN TRANSACTION;

BEGIN TRY
    INSERT INTO Sale (Sale_date, Total_amount, E_id, branch_id, payment)
    VALUES (GETDATE(), 150000, 1, 1, N'Бэлэн');
    
    DECLARE @NewSaleId INT = SCOPE_IDENTITY();
    
    INSERT INTO Sale_item (Sale_id, Product_id, Quantity, Unit_price)
    VALUES 
        (@NewSaleId, 1, 2, 50000), 
        (@NewSaleId, 2, 1, 50000);  

    COMMIT TRANSACTION;
    
    PRINT N'Борлуулалт амжилттай бүртгэгдлээ!';

END TRY
BEGIN CATCH

    ROLLBACK TRANSACTION;
    
    PRINT N'Алдаа гарлаа! Бүх өөрчлөлтийг буцаалаа.';
    PRINT ERROR_MESSAGE(); 
END CATCH;
