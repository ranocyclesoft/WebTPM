USE [TPM_Dev];
GO

SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO

CREATE OR ALTER PROCEDURE dbo.ReceiptEMKL_RetrieveByPk
 @PkReceiptEMKL bigint
AS
BEGIN
 SET NOCOUNT ON;
 SELECT r.Pk_ReceiptEMKL,i.InvoiceNo,i.InvoiceType,c.Name_Customer CustomerName,
        r.AmountIDR,r.AmountUSD,r.SentDate,r.ReceivedDate,r.ReceiverName,r.Notes
 FROM dbo.Tr_ReceiptEMKL r
 JOIN dbo.Tr_InvoiceEMKL i ON i.Pk_InvoiceEMKL=r.Fk_InvoiceEMKL
 JOIN dbo.Ms_Customer c ON c.Pk_Customer=r.Fk_Customer
 WHERE r.Pk_ReceiptEMKL=@PkReceiptEMKL AND r.IsActive=1;
END;
GO

CREATE OR ALTER PROCEDURE dbo.ReceiptEMKL_Update
 @PkReceiptEMKL bigint,@SentDate datetime,@ReceivedDate datetime=NULL,
 @ReceiverName varchar(100)=NULL,@Notes varchar(500)=NULL,@PIC varchar(50)
AS
BEGIN
 SET NOCOUNT ON; SET XACT_ABORT ON;
 IF @ReceivedDate IS NOT NULL AND @ReceivedDate<@SentDate
   THROW 51101,'Received date cannot be earlier than sent date.',1;
 UPDATE dbo.Tr_ReceiptEMKL
 SET SentDate=@SentDate,
     ReceivedDate=@ReceivedDate,
     ReceiverName=NULLIF(LTRIM(RTRIM(@ReceiverName)),''),
     Notes=NULLIF(LTRIM(RTRIM(@Notes)),''),
     LastEditorBy=@PIC,
     LastEditorDate=GETDATE()
 WHERE Pk_ReceiptEMKL=@PkReceiptEMKL AND IsActive=1;
 IF @@ROWCOUNT=0 THROW 51104,'Active customer receipt was not found.',1;
END;
GO

UPDATE dbo.Sys_Menu SET HasEdit_Menu=1 WHERE Code_Menu='M130003';
GO
