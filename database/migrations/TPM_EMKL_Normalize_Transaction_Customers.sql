/* Normalize Receipt/Payment customer snapshots to Ms_Customer references. TPM_Dev only. */
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
IF DB_NAME() <> 'TPM_Dev' THROW 51490, 'This migration may only run against TPM_Dev.', 1;

BEGIN TRAN;

IF COL_LENGTH('dbo.Tr_ReceiptEMKL','Fk_Customer') IS NULL
    ALTER TABLE dbo.Tr_ReceiptEMKL ADD Fk_Customer bigint NULL;
GO

UPDATE r
SET Fk_Customer=i.Fk_Customer
FROM dbo.Tr_ReceiptEMKL r
JOIN dbo.Tr_InvoiceEMKL i ON i.Pk_InvoiceEMKL=r.Fk_InvoiceEMKL
WHERE r.Fk_Customer IS NULL;

IF EXISTS(SELECT 1 FROM dbo.Tr_ReceiptEMKL WHERE Fk_Customer IS NULL)
    THROW 51491, 'Receipt customer migration failed.', 1;
ALTER TABLE dbo.Tr_ReceiptEMKL ALTER COLUMN Fk_Customer bigint NOT NULL;
IF OBJECT_ID('dbo.FK_Tr_ReceiptEMKL_Customer','F') IS NULL
    ALTER TABLE dbo.Tr_ReceiptEMKL ADD CONSTRAINT FK_Tr_ReceiptEMKL_Customer
        FOREIGN KEY(Fk_Customer) REFERENCES dbo.Ms_Customer(Pk_Customer);
IF COL_LENGTH('dbo.Tr_ReceiptEMKL','CustomerName') IS NOT NULL
    ALTER TABLE dbo.Tr_ReceiptEMKL DROP COLUMN CustomerName;

IF COL_LENGTH('dbo.Tr_PaymentEMKL','Fk_Customer') IS NULL
    ALTER TABLE dbo.Tr_PaymentEMKL ADD Fk_Customer bigint NULL;
GO

UPDATE p
SET Fk_Customer=sourceCustomer.Fk_Customer
FROM dbo.Tr_PaymentEMKL p
CROSS APPLY
(
    SELECT TOP(1) i.Fk_Customer
    FROM dbo.Tr_PaymentEMKL_Detail pd
    JOIN dbo.Tr_InvoiceEMKL i ON i.Pk_InvoiceEMKL=pd.Fk_InvoiceEMKL
    WHERE pd.Fk_PaymentEMKL=p.Pk_PaymentEMKL
    ORDER BY pd.Pk_PaymentEMKLDetail
) sourceCustomer
WHERE p.Fk_Customer IS NULL;

IF EXISTS(SELECT 1 FROM dbo.Tr_PaymentEMKL WHERE Fk_Customer IS NULL)
    THROW 51492, 'Payment customer migration failed.', 1;
ALTER TABLE dbo.Tr_PaymentEMKL ALTER COLUMN Fk_Customer bigint NOT NULL;
IF OBJECT_ID('dbo.FK_Tr_PaymentEMKL_Customer','F') IS NULL
    ALTER TABLE dbo.Tr_PaymentEMKL ADD CONSTRAINT FK_Tr_PaymentEMKL_Customer
        FOREIGN KEY(Fk_Customer) REFERENCES dbo.Ms_Customer(Pk_Customer);
IF COL_LENGTH('dbo.Tr_PaymentEMKL','CustomerName') IS NOT NULL
    ALTER TABLE dbo.Tr_PaymentEMKL DROP COLUMN CustomerName;

COMMIT;
