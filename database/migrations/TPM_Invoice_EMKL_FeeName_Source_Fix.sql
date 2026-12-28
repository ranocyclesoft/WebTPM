USE [TPM_Dev];
GO

/*
Invoice print must use the fee description shown in Admin EMKL.
Tr_InvoiceEMKL_Detail remains the financial snapshot; FeeName is resolved
from Tr_AdminEMKLFee through Fk_AdminEMKLFee as requested by the business.
*/
CREATE OR ALTER PROCEDURE dbo.InvoiceEMKL_RetrieveByPk @Pk bigint
AS
BEGIN
    SET NOCOUNT ON;

    SELECT i.*,c.Name_Customer CustomerName,s.Name_Ship ShipName,
           shipper.Name_Customer ShipperName,g.Name_Goods GoodsName,
           d.Name_Destination Destination,b.Name_Bank BankName,
           c.AccCompanyInvoice BankAccount
    FROM dbo.Tr_InvoiceEMKL i
    JOIN dbo.Ms_Customer c ON c.Pk_Customer=i.Fk_Customer
    LEFT JOIN dbo.Ms_Ship s ON s.Pk_Ship=i.Fk_Ship
    LEFT JOIN dbo.Ms_Customer shipper ON shipper.Pk_Customer=i.Fk_Shipper
    LEFT JOIN dbo.Ms_Goods g ON g.Pk_Goods=i.Fk_Goods
    LEFT JOIN dbo.Ms_Destination d ON d.Pk_Destination=i.Fk_Destination
    LEFT JOIN dbo.Ms_Bank b ON b.Pk_Bank=c.Fk_BankInvoice
    WHERE i.Pk_InvoiceEMKL=@Pk AND i.IsActive=1;

    SELECT detail.Pk_InvoiceEMKLDetail,detail.Fk_InvoiceEMKL,
           detail.Fk_AdminEMKLFee,
           COALESCE(NULLIF(LTRIM(RTRIM(fee.FeeName)),''),detail.FeeName) FeeName,
           detail.Description,detail.AmountIDR,detail.AmountUSD
    FROM dbo.Tr_InvoiceEMKL_Detail detail
    LEFT JOIN dbo.Tr_AdminEMKLFee fee
      ON fee.Pk_AdminEMKLFee=detail.Fk_AdminEMKLFee
    WHERE detail.Fk_InvoiceEMKL=@Pk
    ORDER BY detail.Pk_InvoiceEMKLDetail;
END;
GO

