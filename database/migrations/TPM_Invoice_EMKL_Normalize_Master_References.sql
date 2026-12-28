/* Team-lead revision: replace duplicated invoice header text with master references. */
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
IF DB_NAME() <> 'TPM_Dev' THROW 51000, 'This migration may only run against TPM_Dev.', 1;

BEGIN TRAN;

IF COL_LENGTH('dbo.Tr_InvoiceEMKL','Fk_Customer') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD Fk_Customer bigint NULL;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','Fk_Ship') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD Fk_Ship bigint NULL;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','Fk_Shipper') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD Fk_Shipper bigint NULL;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','Fk_Goods') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD Fk_Goods bigint NULL;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','Fk_Destination') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD Fk_Destination bigint NULL;

UPDATE i
SET Fk_Customer=o.Fk_CustomerFrom,
    Fk_Ship=o.Fk_Ship,
    Fk_Shipper=o.Fk_CustomerFrom,
    Fk_Goods=o.Fk_Goods,
    Fk_Destination=destination.Fk_Destination
FROM dbo.Tr_InvoiceEMKL i
JOIN dbo.Tr_OrderEMKL o ON o.Pk_OrderEMKL=i.Fk_OrderEMKL
OUTER APPLY
(
    SELECT TOP (1) x.Fk_Destination
    FROM dbo.Tr_OrderEMKLContainer x
    WHERE x.Fk_OrderEMKL=o.Pk_OrderEMKL
    ORDER BY x.Pk_OrderContainer
) destination;

IF EXISTS (SELECT 1 FROM dbo.Tr_InvoiceEMKL WHERE Fk_Customer IS NULL)
    THROW 51007, 'Invoice customer migration failed because an order has no customer.', 1;
ALTER TABLE dbo.Tr_InvoiceEMKL ALTER COLUMN Fk_Customer bigint NOT NULL;

IF OBJECT_ID('dbo.FK_Tr_InvoiceEMKL_Customer','F') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD CONSTRAINT FK_Tr_InvoiceEMKL_Customer FOREIGN KEY(Fk_Customer) REFERENCES dbo.Ms_Customer(Pk_Customer);
IF OBJECT_ID('dbo.FK_Tr_InvoiceEMKL_Ship','F') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD CONSTRAINT FK_Tr_InvoiceEMKL_Ship FOREIGN KEY(Fk_Ship) REFERENCES dbo.Ms_Ship(Pk_Ship);
IF OBJECT_ID('dbo.FK_Tr_InvoiceEMKL_Shipper','F') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD CONSTRAINT FK_Tr_InvoiceEMKL_Shipper FOREIGN KEY(Fk_Shipper) REFERENCES dbo.Ms_Customer(Pk_Customer);
IF OBJECT_ID('dbo.FK_Tr_InvoiceEMKL_Goods','F') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD CONSTRAINT FK_Tr_InvoiceEMKL_Goods FOREIGN KEY(Fk_Goods) REFERENCES dbo.Ms_Goods(Pk_Goods);
IF OBJECT_ID('dbo.FK_Tr_InvoiceEMKL_Destination','F') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD CONSTRAINT FK_Tr_InvoiceEMKL_Destination FOREIGN KEY(Fk_Destination) REFERENCES dbo.Ms_Destination(Pk_Destination);

IF COL_LENGTH('dbo.Tr_InvoiceEMKL','CustomerName') IS NOT NULL ALTER TABLE dbo.Tr_InvoiceEMKL DROP COLUMN CustomerName;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','ShipName') IS NOT NULL ALTER TABLE dbo.Tr_InvoiceEMKL DROP COLUMN ShipName;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','ShipperName') IS NOT NULL ALTER TABLE dbo.Tr_InvoiceEMKL DROP COLUMN ShipperName;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','GoodsName') IS NOT NULL ALTER TABLE dbo.Tr_InvoiceEMKL DROP COLUMN GoodsName;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','Destination') IS NOT NULL ALTER TABLE dbo.Tr_InvoiceEMKL DROP COLUMN Destination;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','BankName') IS NOT NULL ALTER TABLE dbo.Tr_InvoiceEMKL DROP COLUMN BankName;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','BankAccount') IS NOT NULL ALTER TABLE dbo.Tr_InvoiceEMKL DROP COLUMN BankAccount;

COMMIT;
