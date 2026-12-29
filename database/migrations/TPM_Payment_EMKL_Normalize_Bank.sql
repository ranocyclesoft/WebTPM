/* Normalize Payment EMKL bank to dbo.Ms_Bank. TPM_Dev only. */
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
IF DB_NAME() <> 'TPM_Dev' THROW 51290, 'This migration may only run against TPM_Dev.', 1;

BEGIN TRAN;

IF COL_LENGTH('dbo.Tr_PaymentEMKL','Fk_Bank') IS NULL
    ALTER TABLE dbo.Tr_PaymentEMKL ADD Fk_Bank int NULL;

IF COL_LENGTH('dbo.Tr_PaymentEMKL','BankName') IS NOT NULL
BEGIN
    EXEC(N'
      UPDATE p
      SET Fk_Bank=b.Pk_Bank
      FROM dbo.Tr_PaymentEMKL p
      JOIN dbo.Ms_Bank b ON UPPER(LTRIM(RTRIM(b.Name_Bank)))=UPPER(LTRIM(RTRIM(p.BankName)))
      WHERE p.Fk_Bank IS NULL AND NULLIF(LTRIM(RTRIM(p.BankName)),'''') IS NOT NULL;

      IF EXISTS
      (
        SELECT 1 FROM dbo.Tr_PaymentEMKL
        WHERE NULLIF(LTRIM(RTRIM(BankName)),'''') IS NOT NULL AND Fk_Bank IS NULL
      )
        THROW 51291, ''One or more legacy payment bank names do not match Ms_Bank.'', 1;
    ');
END;

IF OBJECT_ID('dbo.FK_Tr_PaymentEMKL_Bank','F') IS NULL
    ALTER TABLE dbo.Tr_PaymentEMKL ADD CONSTRAINT FK_Tr_PaymentEMKL_Bank
        FOREIGN KEY(Fk_Bank) REFERENCES dbo.Ms_Bank(Pk_Bank);

IF COL_LENGTH('dbo.Tr_PaymentEMKL','BankName') IS NOT NULL
    ALTER TABLE dbo.Tr_PaymentEMKL DROP COLUMN BankName;

COMMIT;
