/* Invoice EMKL - TPM_Dev only. Idempotent development migration.
   Run explicitly against TPM_Dev. Never run against production without review. */
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

/* Accounting - Pembayaran Invoice & Debit Note EMKL */
IF OBJECT_ID('dbo.Tr_PaymentEMKL', 'U') IS NULL
BEGIN
 CREATE TABLE dbo.Tr_PaymentEMKL
 (
  Pk_PaymentEMKL bigint IDENTITY(1,1) NOT NULL CONSTRAINT PK_Tr_PaymentEMKL PRIMARY KEY,
  PaymentNo varchar(50) NOT NULL,
  PaymentDate datetime NOT NULL,
  Fk_Customer bigint NOT NULL,
  Fk_Bank int NULL,
  AmountIDR decimal(18,2) NOT NULL CONSTRAINT DF_Tr_PaymentEMKL_AmountIDR DEFAULT(0),
  AmountUSD decimal(18,2) NOT NULL CONSTRAINT DF_Tr_PaymentEMKL_AmountUSD DEFAULT(0),
  GrossIDR decimal(18,2) NOT NULL CONSTRAINT DF_Tr_PaymentEMKL_GrossIDR DEFAULT(0),
  GrossUSD decimal(18,2) NOT NULL CONSTRAINT DF_Tr_PaymentEMKL_GrossUSD DEFAULT(0),
  PPhIDR decimal(18,2) NOT NULL CONSTRAINT DF_Tr_PaymentEMKL_PPhIDR DEFAULT(0),
  PPhUSD decimal(18,2) NOT NULL CONSTRAINT DF_Tr_PaymentEMKL_PPhUSD DEFAULT(0),
  AdminFeeIDR decimal(18,2) NOT NULL CONSTRAINT DF_Tr_PaymentEMKL_AdminFee DEFAULT(0),
  HasStampDuty bit NOT NULL CONSTRAINT DF_Tr_PaymentEMKL_Stamp DEFAULT(0),
  PaymentMethod varchar(10) NOT NULL,
  Notes varchar(500) NULL,
  CreatorBy varchar(50) NOT NULL,
  CreatorBranch bigint NOT NULL,
  CreatorPosition bigint NOT NULL,
  CreatorDate datetime NOT NULL CONSTRAINT DF_Tr_PaymentEMKL_CreatorDate DEFAULT(GETDATE()),
  IsActive bit NOT NULL CONSTRAINT DF_Tr_PaymentEMKL_IsActive DEFAULT(1),
  CONSTRAINT FK_Tr_PaymentEMKL_Bank FOREIGN KEY(Fk_Bank) REFERENCES dbo.Ms_Bank(Pk_Bank),
  CONSTRAINT FK_Tr_PaymentEMKL_Customer FOREIGN KEY(Fk_Customer) REFERENCES dbo.Ms_Customer(Pk_Customer),
  CONSTRAINT CK_Tr_PaymentEMKL_Method CHECK(PaymentMethod IN ('CASH','GIRO','TRANSFER')),
  CONSTRAINT CK_Tr_PaymentEMKL_Amount CHECK(AmountIDR>0 OR AmountUSD>0)
 );
 CREATE UNIQUE INDEX UX_Tr_PaymentEMKL_NoActive ON dbo.Tr_PaymentEMKL(PaymentNo) WHERE IsActive=1;
END;
GO

IF OBJECT_ID('dbo.Tr_PaymentEMKL_Detail', 'U') IS NULL
BEGIN
 CREATE TABLE dbo.Tr_PaymentEMKL_Detail
 (
  Pk_PaymentEMKLDetail bigint IDENTITY(1,1) NOT NULL CONSTRAINT PK_Tr_PaymentEMKL_Detail PRIMARY KEY,
  Fk_PaymentEMKL bigint NOT NULL,
  Fk_InvoiceEMKL bigint NOT NULL,
  InvoiceNo varchar(50) NOT NULL,
  InvoiceType varchar(20) NOT NULL,
  GrossIDR decimal(18,2) NOT NULL,
  GrossUSD decimal(18,2) NOT NULL,
  PPhIDR decimal(18,2) NOT NULL,
  PPhUSD decimal(18,2) NOT NULL,
  CONSTRAINT FK_Tr_PaymentEMKLDetail_Header FOREIGN KEY(Fk_PaymentEMKL) REFERENCES dbo.Tr_PaymentEMKL(Pk_PaymentEMKL),
  CONSTRAINT FK_Tr_PaymentEMKLDetail_Invoice FOREIGN KEY(Fk_InvoiceEMKL) REFERENCES dbo.Tr_InvoiceEMKL(Pk_InvoiceEMKL)
 );
 CREATE UNIQUE INDEX UX_Tr_PaymentEMKLDetail_Invoice ON dbo.Tr_PaymentEMKL_Detail(Fk_InvoiceEMKL);
END;
GO

CREATE OR ALTER PROCEDURE dbo.PaymentEMKL_RetrieveEligibleInvoice
AS
BEGIN
 SET NOCOUNT ON;
 SELECT i.Pk_InvoiceEMKL,i.InvoiceNo,i.InvoiceType,i.InvoiceDate,c.Name_Customer CustomerName,i.Fk_Customer CustomerId,
        o.Code_OrderEMKL,o.[B/L_No] BLNo,o.AJU_No AJUNo,i.TotalIDR,i.TotalUSD,
        CAST(ISNULL(c.PPh,0) AS bit) IsPPh,
        CAST(CASE WHEN ISNULL(c.PPh,0)=1 THEN i.TotalIDR*0.02 ELSE 0 END AS decimal(18,2)) PPhIDR,
        CAST(CASE WHEN ISNULL(c.PPh,0)=1 THEN i.TotalUSD*0.02 ELSE 0 END AS decimal(18,2)) PPhUSD,
        r.ReceivedDate
 FROM dbo.Tr_InvoiceEMKL i
 JOIN dbo.Tr_OrderEMKL o ON o.Pk_OrderEMKL=i.Fk_OrderEMKL
 JOIN dbo.Ms_Customer c ON c.Pk_Customer=i.Fk_Customer
 LEFT JOIN dbo.Tr_ReceiptEMKL r ON r.Fk_InvoiceEMKL=i.Pk_InvoiceEMKL AND r.IsActive=1
 WHERE i.IsActive=1 AND NOT EXISTS
  (SELECT 1 FROM dbo.Tr_PaymentEMKL_Detail d JOIN dbo.Tr_PaymentEMKL p ON p.Pk_PaymentEMKL=d.Fk_PaymentEMKL
   WHERE d.Fk_InvoiceEMKL=i.Pk_InvoiceEMKL AND p.IsActive=1)
 ORDER BY i.InvoiceDate,i.Pk_InvoiceEMKL;
END;
GO

CREATE OR ALTER PROCEDURE dbo.PaymentEMKL_RetrieveAll
 @StartDate datetime,@FinishDate datetime,@Search varchar(100)=NULL
AS
BEGIN
 SET NOCOUNT ON;
 SELECT p.Pk_PaymentEMKL,p.PaymentNo,p.PaymentDate,c.Name_Customer CustomerName,
        STRING_AGG(d.InvoiceNo,', ') InvoiceNumbers,
        p.GrossIDR,p.GrossUSD,p.PPhIDR,p.PPhUSD,p.AdminFeeIDR,p.HasStampDuty,
        p.AmountIDR,p.AmountUSD,p.PaymentMethod,b.Name_Bank BankName,p.Notes,p.CreatorDate
 FROM dbo.Tr_PaymentEMKL p JOIN dbo.Tr_PaymentEMKL_Detail d ON d.Fk_PaymentEMKL=p.Pk_PaymentEMKL
 LEFT JOIN dbo.Ms_Bank b ON b.Pk_Bank=p.Fk_Bank
 JOIN dbo.Ms_Customer c ON c.Pk_Customer=p.Fk_Customer
 WHERE p.IsActive=1 AND p.PaymentDate>=@StartDate AND p.PaymentDate<DATEADD(day,1,@FinishDate)
  AND (NULLIF(@Search,'') IS NULL OR p.PaymentNo LIKE '%'+@Search+'%' OR c.Name_Customer LIKE '%'+@Search+'%' OR d.InvoiceNo LIKE '%'+@Search+'%')
 GROUP BY p.Pk_PaymentEMKL,p.PaymentNo,p.PaymentDate,c.Name_Customer,p.GrossIDR,p.GrossUSD,
          p.PPhIDR,p.PPhUSD,p.AdminFeeIDR,p.HasStampDuty,p.AmountIDR,p.AmountUSD,
          p.PaymentMethod,b.Name_Bank,p.Notes,p.CreatorDate
 ORDER BY p.PaymentDate DESC,p.Pk_PaymentEMKL DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.PaymentEMKL_Insert
 @PaymentNo varchar(50),@PaymentDate datetime,@FkBank int=NULL,
 @AmountIDR decimal(18,2),@AmountUSD decimal(18,2),@AdminFeeIDR decimal(18,2)=0,
 @HasStampDuty bit=0,@PaymentMethod varchar(10),@Notes varchar(500)=NULL,@InvoiceIds varchar(max),
 @PIC varchar(50),@PICBranch bigint,@PICPosition bigint
AS
BEGIN
 SET NOCOUNT ON; SET XACT_ABORT ON;
 SET @PaymentNo=NULLIF(LTRIM(RTRIM(@PaymentNo)),'');
 IF @PaymentNo IS NULL THROW 51201,'Receipt voucher number is required.',1;
 IF @PaymentMethod NOT IN ('CASH','GIRO','TRANSFER') THROW 51202,'Invalid payment method.',1;
 IF @PaymentMethod='CASH' SET @FkBank=NULL;
 IF @PaymentMethod IN ('GIRO','TRANSFER') AND @FkBank IS NULL THROW 51203,'Bank is required for Giro or Transfer.',1;
 IF @FkBank IS NOT NULL AND NOT EXISTS(SELECT 1 FROM dbo.Ms_Bank WHERE Pk_Bank=@FkBank AND IsActive=1) THROW 51212,'Selected bank is not active or was not found.',1;
 IF @AdminFeeIDR<0 OR @AmountIDR<0 OR @AmountUSD<0 THROW 51204,'Payment values cannot be negative.',1;
 IF EXISTS(SELECT 1 FROM dbo.Tr_PaymentEMKL WHERE PaymentNo=@PaymentNo AND IsActive=1) THROW 51205,'Receipt voucher number already exists.',1;

 DECLARE @Ids table(Id bigint PRIMARY KEY);
 INSERT @Ids SELECT DISTINCT TRY_CONVERT(bigint,value) FROM STRING_SPLIT(@InvoiceIds,',') WHERE TRY_CONVERT(bigint,value) IS NOT NULL;
 IF NOT EXISTS(SELECT 1 FROM @Ids) THROW 51206,'At least one invoice must be selected.',1;
 IF EXISTS(SELECT 1 FROM @Ids x LEFT JOIN dbo.Tr_InvoiceEMKL i ON i.Pk_InvoiceEMKL=x.Id AND i.IsActive=1 WHERE i.Pk_InvoiceEMKL IS NULL)
  THROW 51207,'One or more selected invoices are no longer active.',1;
 IF EXISTS(SELECT 1 FROM @Ids x JOIN dbo.Tr_PaymentEMKL_Detail d ON d.Fk_InvoiceEMKL=x.Id JOIN dbo.Tr_PaymentEMKL p ON p.Pk_PaymentEMKL=d.Fk_PaymentEMKL AND p.IsActive=1)
  THROW 51208,'One or more selected invoices have already been paid.',1;
 IF (SELECT COUNT(DISTINCT i.Fk_Customer) FROM @Ids x JOIN dbo.Tr_InvoiceEMKL i ON i.Pk_InvoiceEMKL=x.Id)<>1
  THROW 51209,'All selected invoices must belong to the same customer.',1;

 DECLARE @GrossIDR decimal(18,2),@GrossUSD decimal(18,2),@PPhIDR decimal(18,2),@PPhUSD decimal(18,2),@Customer varchar(200),@UsePPh bit;
 SELECT @GrossIDR=SUM(i.TotalIDR),@GrossUSD=SUM(i.TotalUSD),@Customer=MAX(c.Name_Customer),@UsePPh=MAX(CONVERT(int,ISNULL(c.PPh,0)))
 FROM @Ids x JOIN dbo.Tr_InvoiceEMKL i ON i.Pk_InvoiceEMKL=x.Id JOIN dbo.Ms_Customer c ON c.Pk_Customer=i.Fk_Customer;
 SET @PPhIDR=CASE WHEN @UsePPh=1 THEN ROUND(@GrossIDR*0.02,2) ELSE 0 END;
 SET @PPhUSD=CASE WHEN @UsePPh=1 THEN ROUND(@GrossUSD*0.02,2) ELSE 0 END;
 IF @AmountIDR<>@GrossIDR-@PPhIDR+@AdminFeeIDR OR @AmountUSD<>@GrossUSD-@PPhUSD
  THROW 51210,'Payment amount must equal selected invoices after PPh 2% and ADM.',1;
 IF @AmountIDR<=0 AND @AmountUSD<=0 THROW 51211,'Payment amount must be greater than zero.',1;

 BEGIN TRAN;
 DECLARE @FkCustomer bigint=(SELECT TOP(1) i.Fk_Customer FROM @Ids x JOIN dbo.Tr_InvoiceEMKL i ON i.Pk_InvoiceEMKL=x.Id);
 INSERT dbo.Tr_PaymentEMKL(PaymentNo,PaymentDate,Fk_Customer,Fk_Bank,AmountIDR,AmountUSD,GrossIDR,GrossUSD,PPhIDR,PPhUSD,AdminFeeIDR,HasStampDuty,PaymentMethod,Notes,CreatorBy,CreatorBranch,CreatorPosition)
 VALUES(@PaymentNo,@PaymentDate,@FkCustomer,@FkBank,@AmountIDR,@AmountUSD,@GrossIDR,@GrossUSD,@PPhIDR,@PPhUSD,@AdminFeeIDR,@HasStampDuty,@PaymentMethod,NULLIF(LTRIM(RTRIM(@Notes)),''),@PIC,@PICBranch,@PICPosition);
 DECLARE @Pk bigint=SCOPE_IDENTITY();
 INSERT dbo.Tr_PaymentEMKL_Detail(Fk_PaymentEMKL,Fk_InvoiceEMKL,InvoiceNo,InvoiceType,GrossIDR,GrossUSD,PPhIDR,PPhUSD)
 SELECT @Pk,i.Pk_InvoiceEMKL,i.InvoiceNo,i.InvoiceType,i.TotalIDR,i.TotalUSD,
        CASE WHEN ISNULL(c.PPh,0)=1 THEN ROUND(i.TotalIDR*0.02,2) ELSE 0 END,
        CASE WHEN ISNULL(c.PPh,0)=1 THEN ROUND(i.TotalUSD*0.02,2) ELSE 0 END
 FROM @Ids x JOIN dbo.Tr_InvoiceEMKL i ON i.Pk_InvoiceEMKL=x.Id JOIN dbo.Ms_Customer c ON c.Pk_Customer=i.Fk_Customer;
 COMMIT;
END;
GO

CREATE OR ALTER PROCEDURE dbo.InvoiceEMKL_RetrieveStatuses
AS
BEGIN
 SET NOCOUNT ON;
 SELECT DISTINCT LTRIM(RTRIM(Status)) Status
 FROM dbo.Tr_OrderEMKL
 WHERE IsActive=1 AND NULLIF(LTRIM(RTRIM(Status)),'') IS NOT NULL
 ORDER BY Status;
END;
GO

IF NOT EXISTS(SELECT 1 FROM dbo.Sys_Menu WHERE Code_Menu='M130004')
 INSERT dbo.Sys_Menu(Code_Menu,Name_Menu,Title_Menu,Link_Menu,ParentCode_Menu,Level_Menu,
  HasView_Menu,HasAdd_Menu,HasEdit_Menu,HasDelete_Menu,HasPrint_Menu,HasApprove_Menu,
  HasUnApprove_Menu,HasCancel_Menu,HasActive_Menu,HasAdmin_Menu)
 VALUES('M130004','Pembayaran EMKL','Pembayaran EMKL','payment_emkl_view','M130001',2,1,1,0,0,0,0,0,0,0,0);
GO

IF DB_NAME() <> 'TPM_Dev'
    THROW 51000, 'Migration is restricted to TPM_Dev.', 1;
GO

IF TYPE_ID('dbo.AdminEMKLFeeList') IS NULL
    EXEC('CREATE TYPE dbo.AdminEMKLFeeList AS TABLE
    (
        FeeName varchar(50) NOT NULL,
        Description varchar(250) NULL,
        Bill_Type varchar(20) NOT NULL,
        HPI_IDRPrice decimal(18,2) NULL,
        HPI_USDPrice decimal(18,2) NULL,
        Invoice_IDRPrice decimal(18,2) NULL,
        Invoice_USDPrice decimal(18,2) NULL,
        Income_IDRPrice decimal(18,2) NULL,
        Income_USDPrice decimal(18,2) NULL
    )');
GO

CREATE OR ALTER PROCEDURE dbo.AdminEMKLFee_Replace
    @FkOrderEMKL bigint,
    @Fees dbo.AdminEMKLFeeList READONLY
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    BEGIN TRAN;
    DELETE FROM dbo.Tr_AdminEMKLFee WHERE Fk_OrderEMKL = @FkOrderEMKL;
    INSERT dbo.Tr_AdminEMKLFee
        (Fk_OrderEMKL, FeeName, Description, Bill_Type, HPI_IDRPrice, HPI_USDPrice,
         Invoice_IDRPrice, Invoice_USDPrice, Income_IDRPrice, Income_USDPrice)
    SELECT @FkOrderEMKL, FeeName, NULLIF(Description, ''), Bill_Type,
           HPI_IDRPrice, HPI_USDPrice, Invoice_IDRPrice, Invoice_USDPrice,
           Income_IDRPrice, Income_USDPrice
    FROM @Fees
    WHERE Bill_Type IN ('JASA','TRUCKING','REIMBURSE','DN_CASE')
      AND NULLIF(LTRIM(RTRIM(FeeName)), '') IS NOT NULL;
    COMMIT;
END;
GO

CREATE OR ALTER PROCEDURE dbo.AdminEMKFee_Retrieve @FkOrderEMKL bigint
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.Tr_AdminEMKLFee WHERE Fk_OrderEMKL = @FkOrderEMKL ORDER BY Pk_AdminEMKLFee;
END;
GO

IF OBJECT_ID('dbo.Tr_InvoiceEMKL', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Tr_InvoiceEMKL
    (
        Pk_InvoiceEMKL bigint IDENTITY(1,1) NOT NULL CONSTRAINT PK_Tr_InvoiceEMKL PRIMARY KEY,
        Fk_OrderEMKL bigint NOT NULL,
        InvoiceType varchar(20) NOT NULL,
        InvoiceNo varchar(50) NOT NULL,
        InvoiceDate datetime NOT NULL,
        Fk_Customer bigint NOT NULL,
        BLNo varchar(50) NULL,
        AJUNo varchar(50) NULL,
        Party varchar(250) NULL,
        Fk_Ship bigint NULL,
        Fk_Shipper bigint NULL,
        Fk_Goods bigint NULL,
        Fk_Destination bigint NULL,
        TotalIDR decimal(18,2) NOT NULL,
        TotalUSD decimal(18,2) NOT NULL,
        DocumentStatus varchar(20) NOT NULL CONSTRAINT DF_Tr_InvoiceEMKL_Status DEFAULT ('ISSUED'),
        PrintCount int NOT NULL CONSTRAINT DF_Tr_InvoiceEMKL_PrintCount DEFAULT (0),
        LastPrintedDate datetime NULL,
        LastPrintedBy varchar(50) NULL,
        SentDate datetime NULL,
        PaidDate datetime NULL,
        CreatorBy varchar(50) NOT NULL,
        CreatorDate datetime NOT NULL CONSTRAINT DF_Tr_InvoiceEMKL_CreatorDate DEFAULT (GETDATE()),
        CreatorBranch bigint NOT NULL,
        CreatorPosition bigint NOT NULL,
        IsActive bit NOT NULL CONSTRAINT DF_Tr_InvoiceEMKL_IsActive DEFAULT (1),
        CONSTRAINT FK_Tr_InvoiceEMKL_Order FOREIGN KEY (Fk_OrderEMKL) REFERENCES dbo.Tr_OrderEMKL(Pk_OrderEMKL),
        CONSTRAINT FK_Tr_InvoiceEMKL_Customer FOREIGN KEY (Fk_Customer) REFERENCES dbo.Ms_Customer(Pk_Customer),
        CONSTRAINT FK_Tr_InvoiceEMKL_Ship FOREIGN KEY (Fk_Ship) REFERENCES dbo.Ms_Ship(Pk_Ship),
        CONSTRAINT FK_Tr_InvoiceEMKL_Shipper FOREIGN KEY (Fk_Shipper) REFERENCES dbo.Ms_Customer(Pk_Customer),
        CONSTRAINT FK_Tr_InvoiceEMKL_Goods FOREIGN KEY (Fk_Goods) REFERENCES dbo.Ms_Goods(Pk_Goods),
        CONSTRAINT FK_Tr_InvoiceEMKL_Destination FOREIGN KEY (Fk_Destination) REFERENCES dbo.Ms_Destination(Pk_Destination),
        CONSTRAINT CK_Tr_InvoiceEMKL_Type CHECK (InvoiceType IN ('JASA','TRUCKING','REIMBURSE','DN_CASE')),
        CONSTRAINT CK_Tr_InvoiceEMKL_Total CHECK (TotalIDR > 0 OR TotalUSD > 0)
    );
    CREATE UNIQUE INDEX UX_Tr_InvoiceEMKL_No ON dbo.Tr_InvoiceEMKL(InvoiceNo);
    CREATE UNIQUE INDEX UX_Tr_InvoiceEMKL_OrderTypeActive
        ON dbo.Tr_InvoiceEMKL(Fk_OrderEMKL, InvoiceType) WHERE IsActive = 1;
END;
GO

/* Normalize the legacy invoice snapshot columns according to the team-lead notes. */
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','Fk_Customer') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD Fk_Customer bigint NULL;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','Fk_Ship') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD Fk_Ship bigint NULL;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','Fk_Shipper') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD Fk_Shipper bigint NULL;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','Fk_Goods') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD Fk_Goods bigint NULL;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','Fk_Destination') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD Fk_Destination bigint NULL;
GO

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
) destination
WHERE i.Fk_Customer IS NULL OR i.Fk_Ship IS NULL OR i.Fk_Shipper IS NULL
   OR i.Fk_Goods IS NULL OR i.Fk_Destination IS NULL;
GO

IF EXISTS (SELECT 1 FROM dbo.Tr_InvoiceEMKL WHERE Fk_Customer IS NULL)
    THROW 51007, 'Invoice customer migration failed because an order has no customer.', 1;
ALTER TABLE dbo.Tr_InvoiceEMKL ALTER COLUMN Fk_Customer bigint NOT NULL;
GO

IF OBJECT_ID('dbo.FK_Tr_InvoiceEMKL_Customer','F') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD CONSTRAINT FK_Tr_InvoiceEMKL_Customer FOREIGN KEY(Fk_Customer) REFERENCES dbo.Ms_Customer(Pk_Customer);
IF OBJECT_ID('dbo.FK_Tr_InvoiceEMKL_Ship','F') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD CONSTRAINT FK_Tr_InvoiceEMKL_Ship FOREIGN KEY(Fk_Ship) REFERENCES dbo.Ms_Ship(Pk_Ship);
IF OBJECT_ID('dbo.FK_Tr_InvoiceEMKL_Shipper','F') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD CONSTRAINT FK_Tr_InvoiceEMKL_Shipper FOREIGN KEY(Fk_Shipper) REFERENCES dbo.Ms_Customer(Pk_Customer);
IF OBJECT_ID('dbo.FK_Tr_InvoiceEMKL_Goods','F') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD CONSTRAINT FK_Tr_InvoiceEMKL_Goods FOREIGN KEY(Fk_Goods) REFERENCES dbo.Ms_Goods(Pk_Goods);
IF OBJECT_ID('dbo.FK_Tr_InvoiceEMKL_Destination','F') IS NULL ALTER TABLE dbo.Tr_InvoiceEMKL ADD CONSTRAINT FK_Tr_InvoiceEMKL_Destination FOREIGN KEY(Fk_Destination) REFERENCES dbo.Ms_Destination(Pk_Destination);
GO

IF COL_LENGTH('dbo.Tr_InvoiceEMKL','CustomerName') IS NOT NULL ALTER TABLE dbo.Tr_InvoiceEMKL DROP COLUMN CustomerName;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','ShipName') IS NOT NULL ALTER TABLE dbo.Tr_InvoiceEMKL DROP COLUMN ShipName;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','ShipperName') IS NOT NULL ALTER TABLE dbo.Tr_InvoiceEMKL DROP COLUMN ShipperName;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','GoodsName') IS NOT NULL ALTER TABLE dbo.Tr_InvoiceEMKL DROP COLUMN GoodsName;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','Destination') IS NOT NULL ALTER TABLE dbo.Tr_InvoiceEMKL DROP COLUMN Destination;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','BankName') IS NOT NULL ALTER TABLE dbo.Tr_InvoiceEMKL DROP COLUMN BankName;
IF COL_LENGTH('dbo.Tr_InvoiceEMKL','BankAccount') IS NOT NULL ALTER TABLE dbo.Tr_InvoiceEMKL DROP COLUMN BankAccount;
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id=OBJECT_ID('dbo.Tr_InvoiceEMKL') AND name='UX_Tr_InvoiceEMKL_No')
    CREATE UNIQUE INDEX UX_Tr_InvoiceEMKL_No ON dbo.Tr_InvoiceEMKL(InvoiceNo);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id=OBJECT_ID('dbo.Tr_InvoiceEMKL') AND name='UX_Tr_InvoiceEMKL_OrderTypeActive')
    CREATE UNIQUE INDEX UX_Tr_InvoiceEMKL_OrderTypeActive
        ON dbo.Tr_InvoiceEMKL(Fk_OrderEMKL, InvoiceType) WHERE IsActive = 1;
GO

IF OBJECT_ID('dbo.Tr_InvoiceEMKL_Detail', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Tr_InvoiceEMKL_Detail
    (
        Pk_InvoiceEMKLDetail bigint IDENTITY(1,1) NOT NULL CONSTRAINT PK_Tr_InvoiceEMKL_Detail PRIMARY KEY,
        Fk_InvoiceEMKL bigint NOT NULL,
        Fk_AdminEMKLFee bigint NOT NULL,
        FeeName varchar(50) NOT NULL,
        Description varchar(250) NULL,
        AmountIDR decimal(18,2) NOT NULL,
        AmountUSD decimal(18,2) NOT NULL,
        CONSTRAINT FK_Tr_InvoiceEMKLDetail_Header FOREIGN KEY (Fk_InvoiceEMKL) REFERENCES dbo.Tr_InvoiceEMKL(Pk_InvoiceEMKL),
        CONSTRAINT CK_Tr_InvoiceEMKLDetail_Amount CHECK (AmountIDR > 0 OR AmountUSD > 0)
    );
    CREATE UNIQUE INDEX UX_Tr_InvoiceEMKLDetail_Fee ON dbo.Tr_InvoiceEMKL_Detail(Fk_AdminEMKLFee);
END;
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id=OBJECT_ID('dbo.Tr_InvoiceEMKL_Detail') AND name='UX_Tr_InvoiceEMKLDetail_Fee')
    CREATE UNIQUE INDEX UX_Tr_InvoiceEMKLDetail_Fee ON dbo.Tr_InvoiceEMKL_Detail(Fk_AdminEMKLFee);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id=OBJECT_ID('dbo.Ms_Counter') AND name='UX_Ms_Counter_Module')
    CREATE UNIQUE INDEX UX_Ms_Counter_Module ON dbo.Ms_Counter(Module);
GO

DECLARE @CounterSeed TABLE(Module varchar(50),InvoiceType varchar(20),Prefix varchar(25),Example varchar(50));
INSERT @CounterSeed(Module,InvoiceType,Prefix,Example) VALUES
 ('Invoice EMKL','JASA','INV/EMKL','00001/INV/EMKL/ALIAS/XII/26'),
 ('Invoice Trucking EMKL','TRUCKING','INV/Trucking.EMKL','00001/INV/Trucking.EMKL/ALIAS/XII/26'),
 ('Debit Note EMKL','REIMBURSE','DN/EMKL','00001/DN/EMKL/ALIAS/XII/26'),
 ('Debit Note Case EMKL','DN_CASE','DN/C.EMKL','00001/DN/C.EMKL/ALIAS/XII/26');

CREATE TABLE #LegacyInvoiceCounter(InvoiceType varchar(20),LastNumber int);
IF OBJECT_ID('dbo.Ms_InvoiceEMKLCounter','U') IS NOT NULL
    EXEC('INSERT #LegacyInvoiceCounter(InvoiceType,LastNumber)
          SELECT InvoiceType,MAX(LastNumber) FROM dbo.Ms_InvoiceEMKLCounter GROUP BY InvoiceType');

INSERT dbo.Ms_Counter(Module,Counter,First,Middle,Last,Digit,Example,CreatorBy,CreatorDate,CreatorBranch,CreatorPosition,IsActive)
SELECT s.Module,
       CASE WHEN ISNULL(oldCounter.LastNumber,0)>ISNULL(invoiceCounter.LastNumber,0) THEN ISNULL(oldCounter.LastNumber,0) ELSE ISNULL(invoiceCounter.LastNumber,0) END,
       s.Prefix,'','',5,s.Example,'migration',GETDATE(),0,0,1
FROM @CounterSeed s
OUTER APPLY (SELECT MAX(c.LastNumber) LastNumber FROM #LegacyInvoiceCounter c WHERE c.InvoiceType=s.InvoiceType) oldCounter
OUTER APPLY (SELECT MAX(TRY_CONVERT(int,LEFT(i.InvoiceNo,CHARINDEX('/',i.InvoiceNo+'/')-1))) LastNumber FROM dbo.Tr_InvoiceEMKL i WHERE i.InvoiceType=s.InvoiceType) invoiceCounter
WHERE NOT EXISTS(SELECT 1 FROM dbo.Ms_Counter c WHERE c.Module=s.Module);
DROP TABLE #LegacyInvoiceCounter;
GO

CREATE OR ALTER PROCEDURE dbo.InvoiceEMKL_Generate
    @FkOrderEMKL bigint,
    @InvoiceType varchar(20),
    @InvoiceDate datetime,
    @PIC varchar(50),
    @PICBranch bigint,
    @PICPosition bigint,
    @Result bigint OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
    IF @InvoiceType NOT IN ('JASA','TRUCKING','REIMBURSE','DN_CASE') THROW 51001, 'Invalid invoice type.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.Tr_OrderEMKL WHERE Pk_OrderEMKL=@FkOrderEMKL AND IsActive=1)
        THROW 51002, 'Active EMKL order was not found.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.Tr_AdminEMKLFee f WHERE f.Fk_OrderEMKL=@FkOrderEMKL AND f.Bill_Type=@InvoiceType
                   AND (ISNULL(f.Invoice_IDRPrice,0)>0 OR ISNULL(f.Invoice_USDPrice,0)>0))
        THROW 51003, 'No billable fee is available for this type.', 1;

    BEGIN TRAN;
    IF EXISTS (SELECT 1 FROM dbo.Tr_InvoiceEMKL WITH (UPDLOCK,HOLDLOCK)
               WHERE Fk_OrderEMKL=@FkOrderEMKL AND InvoiceType=@InvoiceType AND IsActive=1)
        THROW 51004, 'An active invoice already exists for this order and type.', 1;

    DECLARE @Year smallint=YEAR(@InvoiceDate), @Next int, @InvoiceNo varchar(50),
            @Prefix varchar(25), @CustomerAlias varchar(20), @RomanMonth varchar(4), @CounterModule varchar(50);

    SELECT @CustomerAlias=NULLIF(LTRIM(RTRIM(c.Code_Alias)),'')
    FROM dbo.Tr_OrderEMKL o
    JOIN dbo.Ms_Customer c ON c.Pk_Customer=o.Fk_CustomerFrom
    WHERE o.Pk_OrderEMKL=@FkOrderEMKL;

    IF @CustomerAlias IS NULL
        THROW 51005, 'Customer alias is required to generate the invoice number.', 1;

    SET @RomanMonth=CASE MONTH(@InvoiceDate)
        WHEN 1 THEN 'I' WHEN 2 THEN 'II' WHEN 3 THEN 'III' WHEN 4 THEN 'IV'
        WHEN 5 THEN 'V' WHEN 6 THEN 'VI' WHEN 7 THEN 'VII' WHEN 8 THEN 'VIII'
        WHEN 9 THEN 'IX' WHEN 10 THEN 'X' WHEN 11 THEN 'XI' ELSE 'XII' END;
    SET @CounterModule=CASE @InvoiceType
        WHEN 'JASA' THEN 'Invoice EMKL'
        WHEN 'TRUCKING' THEN 'Invoice Trucking EMKL'
        WHEN 'REIMBURSE' THEN 'Debit Note EMKL'
        ELSE 'Debit Note Case EMKL' END;
    SELECT @Next=Counter+1,@Prefix=NULLIF(LTRIM(RTRIM(ISNULL(First,'')+ISNULL(Middle,'')+ISNULL(Last,''))),'')
    FROM dbo.Ms_Counter WITH (UPDLOCK,HOLDLOCK)
    WHERE Module=@CounterModule AND IsActive=1;
    IF @Next IS NULL OR @Prefix IS NULL
        THROW 51006, 'Active invoice counter configuration was not found in Ms_Counter.', 1;
    UPDATE dbo.Ms_Counter SET Counter=@Next,EditorBy=@PIC,EditorDate=GETDATE(),EditorBranch=@PICBranch,EditorPosition=@PICPosition
    WHERE Module=@CounterModule AND IsActive=1;
    SET @InvoiceNo=RIGHT('00000'+CONVERT(varchar(10),@Next),5)+'/'+@Prefix+'/'+
                   @CustomerAlias+'/'+@RomanMonth+'/'+RIGHT(CONVERT(varchar(4),@Year),2);

    INSERT dbo.Tr_InvoiceEMKL
      (Fk_OrderEMKL,InvoiceType,InvoiceNo,InvoiceDate,Fk_Customer,BLNo,AJUNo,Party,Fk_Ship,
       Fk_Shipper,Fk_Goods,Fk_Destination,TotalIDR,TotalUSD,
       CreatorBy,CreatorBranch,CreatorPosition)
    SELECT o.Pk_OrderEMKL,@InvoiceType,@InvoiceNo,@InvoiceDate,o.Fk_CustomerFrom,o.[B/L_No],o.AJU_No,
      (SELECT STRING_AGG(CONCAT(CONVERT(varchar(20),x.Volume),'x',x.Size),', ') FROM dbo.Tr_OrderEMKLContainer x WHERE x.Fk_OrderEMKL=o.Pk_OrderEMKL),
      o.Fk_Ship,o.Fk_CustomerFrom,o.Fk_Goods,
      (SELECT TOP (1) x.Fk_Destination FROM dbo.Tr_OrderEMKLContainer x WHERE x.Fk_OrderEMKL=o.Pk_OrderEMKL ORDER BY x.Pk_OrderContainer),
      (SELECT SUM(ISNULL(f.Invoice_IDRPrice,0)) FROM dbo.Tr_AdminEMKLFee f WHERE f.Fk_OrderEMKL=o.Pk_OrderEMKL AND f.Bill_Type=@InvoiceType AND (ISNULL(f.Invoice_IDRPrice,0)>0 OR ISNULL(f.Invoice_USDPrice,0)>0)),
      (SELECT SUM(ISNULL(f.Invoice_USDPrice,0)) FROM dbo.Tr_AdminEMKLFee f WHERE f.Fk_OrderEMKL=o.Pk_OrderEMKL AND f.Bill_Type=@InvoiceType AND (ISNULL(f.Invoice_IDRPrice,0)>0 OR ISNULL(f.Invoice_USDPrice,0)>0)),
      @PIC,@PICBranch,@PICPosition
    FROM dbo.Tr_OrderEMKL o
    JOIN dbo.Ms_Customer c ON c.Pk_Customer=o.Fk_CustomerFrom
    WHERE o.Pk_OrderEMKL=@FkOrderEMKL;
    SET @Result=SCOPE_IDENTITY();
    INSERT dbo.Tr_InvoiceEMKL_Detail(Fk_InvoiceEMKL,Fk_AdminEMKLFee,FeeName,Description,AmountIDR,AmountUSD)
    SELECT @Result,f.Pk_AdminEMKLFee,f.FeeName,f.Description,ISNULL(f.Invoice_IDRPrice,0),ISNULL(f.Invoice_USDPrice,0)
    FROM dbo.Tr_AdminEMKLFee f
    WHERE f.Fk_OrderEMKL=@FkOrderEMKL AND f.Bill_Type=@InvoiceType
      AND (ISNULL(f.Invoice_IDRPrice,0)>0 OR ISNULL(f.Invoice_USDPrice,0)>0);
    COMMIT;
END;
GO

IF OBJECT_ID('dbo.Ms_InvoiceEMKLCounter','U') IS NOT NULL
    DROP TABLE dbo.Ms_InvoiceEMKLCounter;
GO

CREATE OR ALTER PROCEDURE dbo.InvoiceEMKL_RetrieveAll
    @StartDate datetime, @FinishDate datetime, @Search varchar(100)=NULL, @Status varchar(50)=NULL
AS
BEGIN
 SET NOCOUNT ON;
 SELECT o.Pk_OrderEMKL,o.Date_OrderDocument,o.Code_OrderEMKL,c.Name_Customer CustomerOrder,
        o.[B/L_No] BLNo,o.AJU_No AJUNo,o.Status OrderStatus,'NOT VERIFIED' GuaranteeStatus,
        MAX(CASE WHEN i.InvoiceType='JASA' THEN i.Pk_InvoiceEMKL END) JasaId,
        MAX(CASE WHEN i.InvoiceType='JASA' THEN i.InvoiceNo END) JasaNo,
        MAX(CASE WHEN i.InvoiceType='JASA' THEN i.PrintCount END) JasaPrintCount,
        MAX(CASE WHEN i.InvoiceType='TRUCKING' THEN i.Pk_InvoiceEMKL END) TruckingId,
        MAX(CASE WHEN i.InvoiceType='TRUCKING' THEN i.InvoiceNo END) TruckingNo,
        MAX(CASE WHEN i.InvoiceType='TRUCKING' THEN i.PrintCount END) TruckingPrintCount,
        MAX(CASE WHEN i.InvoiceType='REIMBURSE' THEN i.Pk_InvoiceEMKL END) ReimburseId,
        MAX(CASE WHEN i.InvoiceType='REIMBURSE' THEN i.InvoiceNo END) ReimburseNo,
        MAX(CASE WHEN i.InvoiceType='REIMBURSE' THEN i.PrintCount END) ReimbursePrintCount,
        MAX(CASE WHEN i.InvoiceType='DN_CASE' THEN i.Pk_InvoiceEMKL END) DNCaseId,
        MAX(CASE WHEN i.InvoiceType='DN_CASE' THEN i.InvoiceNo END) DNCaseNo,
        MAX(CASE WHEN i.InvoiceType='DN_CASE' THEN i.PrintCount END) DNCasePrintCount,
        SUM(CASE WHEN f.Bill_Type='JASA' AND (ISNULL(f.Invoice_IDRPrice,0)>0 OR ISNULL(f.Invoice_USDPrice,0)>0) THEN 1 ELSE 0 END) JasaFeeCount,
        SUM(CASE WHEN f.Bill_Type='TRUCKING' AND (ISNULL(f.Invoice_IDRPrice,0)>0 OR ISNULL(f.Invoice_USDPrice,0)>0) THEN 1 ELSE 0 END) TruckingFeeCount,
        SUM(CASE WHEN f.Bill_Type='REIMBURSE' AND (ISNULL(f.Invoice_IDRPrice,0)>0 OR ISNULL(f.Invoice_USDPrice,0)>0) THEN 1 ELSE 0 END) ReimburseFeeCount,
        SUM(CASE WHEN f.Bill_Type='DN_CASE' AND (ISNULL(f.Invoice_IDRPrice,0)>0 OR ISNULL(f.Invoice_USDPrice,0)>0) THEN 1 ELSE 0 END) DNCaseFeeCount
 FROM dbo.Tr_OrderEMKL o JOIN dbo.Ms_Customer c ON c.Pk_Customer=o.Fk_CustomerFrom
 LEFT JOIN dbo.Tr_AdminEMKLFee f ON f.Fk_OrderEMKL=o.Pk_OrderEMKL
 LEFT JOIN dbo.Tr_InvoiceEMKL i ON i.Fk_OrderEMKL=o.Pk_OrderEMKL AND i.IsActive=1
 WHERE o.IsActive=1 AND o.Date_OrderDocument>=@StartDate AND o.Date_OrderDocument<DATEADD(day,1,@FinishDate)
   AND (NULLIF(@Search,'') IS NULL OR o.Code_OrderEMKL LIKE '%'+@Search+'%' OR c.Name_Customer LIKE '%'+@Search+'%' OR o.[B/L_No] LIKE '%'+@Search+'%' OR o.AJU_No LIKE '%'+@Search+'%')
   AND (NULLIF(@Status,'') IS NULL OR o.Status=@Status)
 GROUP BY o.Pk_OrderEMKL,o.Date_OrderDocument,o.Code_OrderEMKL,c.Name_Customer,o.[B/L_No],o.AJU_No,o.Status;
END;
GO

CREATE OR ALTER PROCEDURE dbo.InvoiceEMKL_RetrieveByPk @Pk bigint
AS
BEGIN
 SET NOCOUNT ON;
 SELECT i.*,c.Name_Customer CustomerName,s.Name_Ship ShipName,shipper.Name_Customer ShipperName,
        g.Name_Goods GoodsName,d.Name_Destination Destination,
        b.Name_Bank BankName,c.AccCompanyInvoice BankAccount
 FROM dbo.Tr_InvoiceEMKL i
 JOIN dbo.Ms_Customer c ON c.Pk_Customer=i.Fk_Customer
 LEFT JOIN dbo.Ms_Ship s ON s.Pk_Ship=i.Fk_Ship
 LEFT JOIN dbo.Ms_Customer shipper ON shipper.Pk_Customer=i.Fk_Shipper
 LEFT JOIN dbo.Ms_Goods g ON g.Pk_Goods=i.Fk_Goods
 LEFT JOIN dbo.Ms_Destination d ON d.Pk_Destination=i.Fk_Destination
 LEFT JOIN dbo.Ms_Bank b ON b.Pk_Bank=c.Fk_BankInvoice
 WHERE i.Pk_InvoiceEMKL=@Pk AND i.IsActive=1;
 SELECT d.Pk_InvoiceEMKLDetail,d.Fk_InvoiceEMKL,d.Fk_AdminEMKLFee,
        COALESCE(NULLIF(LTRIM(RTRIM(f.FeeName)),''),d.FeeName) FeeName,
        d.Description,d.AmountIDR,d.AmountUSD
 FROM dbo.Tr_InvoiceEMKL_Detail d
 LEFT JOIN dbo.Tr_AdminEMKLFee f ON f.Pk_AdminEMKLFee=d.Fk_AdminEMKLFee
 WHERE d.Fk_InvoiceEMKL=@Pk
 ORDER BY d.Pk_InvoiceEMKLDetail;
END;
GO

CREATE OR ALTER PROCEDURE dbo.InvoiceEMKL_RecordPrint @Pk bigint,@PIC varchar(50)
AS
BEGIN
 SET NOCOUNT ON;
 UPDATE dbo.Tr_InvoiceEMKL SET PrintCount=PrintCount+1,LastPrintedDate=GETDATE(),LastPrintedBy=@PIC
 WHERE Pk_InvoiceEMKL=@Pk AND IsActive=1;
 IF @@ROWCOUNT=0 THROW 51005,'Invoice not found.',1;
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Sys_Menu WHERE Code_Menu='M130001')
    INSERT dbo.Sys_Menu(Code_Menu,Name_Menu,Title_Menu,Link_Menu,ParentCode_Menu,Level_Menu,
      HasView_Menu,HasAdd_Menu,HasEdit_Menu,HasDelete_Menu,HasPrint_Menu,HasApprove_Menu,
      HasUnApprove_Menu,HasCancel_Menu,HasActive_Menu,HasAdmin_Menu)
    VALUES('M130001','Admin EMKL','Admin EMKL','#','0',1,1,0,0,0,0,0,0,0,0,0);
IF NOT EXISTS (SELECT 1 FROM dbo.Sys_Menu WHERE Code_Menu='M130002')
    INSERT dbo.Sys_Menu(Code_Menu,Name_Menu,Title_Menu,Link_Menu,ParentCode_Menu,Level_Menu,
      HasView_Menu,HasAdd_Menu,HasEdit_Menu,HasDelete_Menu,HasPrint_Menu,HasApprove_Menu,
      HasUnApprove_Menu,HasCancel_Menu,HasActive_Menu,HasAdmin_Menu)
    VALUES('M130002','Invoice EMKL','Invoice EMKL','invoice_emkl_view','M130001',2,1,1,0,0,1,0,0,0,0,0);
GO

IF OBJECT_ID('dbo.Tr_ReceiptEMKL', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Tr_ReceiptEMKL
    (
        Pk_ReceiptEMKL bigint IDENTITY(1,1) NOT NULL CONSTRAINT PK_Tr_ReceiptEMKL PRIMARY KEY,
        Fk_InvoiceEMKL bigint NOT NULL,
        Fk_Customer bigint NOT NULL,
        AmountIDR decimal(18,2) NOT NULL CONSTRAINT DF_Tr_ReceiptEMKL_IDR DEFAULT (0),
        AmountUSD decimal(18,2) NOT NULL CONSTRAINT DF_Tr_ReceiptEMKL_USD DEFAULT (0),
        SentDate datetime NOT NULL,
        ReceivedDate datetime NULL,
        ReceiverName varchar(100) NULL,
        Notes varchar(500) NULL,
        CreatorBy varchar(50) NOT NULL,
        CreatorBranch bigint NOT NULL,
        CreatorPosition bigint NOT NULL,
        CreatorDate datetime NOT NULL CONSTRAINT DF_Tr_ReceiptEMKL_CreatorDate DEFAULT (GETDATE()),
        LastEditorBy varchar(50) NULL,
        LastEditorDate datetime NULL,
        IsActive bit NOT NULL CONSTRAINT DF_Tr_ReceiptEMKL_IsActive DEFAULT (1),
        CONSTRAINT FK_Tr_ReceiptEMKL_Invoice FOREIGN KEY (Fk_InvoiceEMKL) REFERENCES dbo.Tr_InvoiceEMKL(Pk_InvoiceEMKL),
        CONSTRAINT FK_Tr_ReceiptEMKL_Customer FOREIGN KEY (Fk_Customer) REFERENCES dbo.Ms_Customer(Pk_Customer),
        CONSTRAINT CK_Tr_ReceiptEMKL_Amount CHECK (AmountIDR > 0 OR AmountUSD > 0)
    );
    CREATE UNIQUE INDEX UX_Tr_ReceiptEMKL_InvoiceActive ON dbo.Tr_ReceiptEMKL(Fk_InvoiceEMKL) WHERE IsActive=1;
END;
GO

CREATE OR ALTER PROCEDURE dbo.ReceiptEMKL_RetrieveAll
    @StartDate datetime,@FinishDate datetime,@Search varchar(100)=NULL
AS
BEGIN
 SET NOCOUNT ON;
 SELECT r.Pk_ReceiptEMKL,i.InvoiceNo,i.InvoiceType,c.Name_Customer CustomerName,r.AmountIDR,r.AmountUSD,
        r.SentDate,r.ReceivedDate,r.ReceiverName,r.Notes
 FROM dbo.Tr_ReceiptEMKL r
 JOIN dbo.Tr_InvoiceEMKL i ON i.Pk_InvoiceEMKL=r.Fk_InvoiceEMKL
 JOIN dbo.Ms_Customer c ON c.Pk_Customer=r.Fk_Customer
 WHERE r.IsActive=1 AND r.SentDate>=@StartDate AND r.SentDate<DATEADD(day,1,@FinishDate)
   AND (NULLIF(@Search,'') IS NULL OR i.InvoiceNo LIKE '%'+@Search+'%' OR c.Name_Customer LIKE '%'+@Search+'%')
 ORDER BY r.SentDate DESC,r.Pk_ReceiptEMKL DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.ReceiptEMKL_RetrieveEligibleInvoice
AS
BEGIN
 SET NOCOUNT ON;
 SELECT i.Pk_InvoiceEMKL,i.InvoiceNo,i.InvoiceType,c.Name_Customer CustomerName,i.TotalIDR,i.TotalUSD
 FROM dbo.Tr_InvoiceEMKL i
 JOIN dbo.Ms_Customer c ON c.Pk_Customer=i.Fk_Customer
 WHERE i.IsActive=1 AND NOT EXISTS
   (SELECT 1 FROM dbo.Tr_ReceiptEMKL r WHERE r.Fk_InvoiceEMKL=i.Pk_InvoiceEMKL AND r.IsActive=1)
 ORDER BY i.InvoiceDate DESC,i.Pk_InvoiceEMKL DESC;
END;
GO

CREATE OR ALTER PROCEDURE dbo.ReceiptEMKL_Insert
 @FkInvoiceEMKL bigint,@SentDate datetime,@ReceivedDate datetime=NULL,@ReceiverName varchar(100)=NULL,
 @Notes varchar(500)=NULL,@PIC varchar(50),@PICBranch bigint,@PICPosition bigint
AS
BEGIN
 SET NOCOUNT ON; SET XACT_ABORT ON;
 IF @ReceivedDate IS NOT NULL AND @ReceivedDate<@SentDate THROW 51101,'Received date cannot be earlier than sent date.',1;
 IF EXISTS(SELECT 1 FROM dbo.Tr_ReceiptEMKL WHERE Fk_InvoiceEMKL=@FkInvoiceEMKL AND IsActive=1)
   THROW 51102,'An active customer receipt already exists for this invoice.',1;
 INSERT dbo.Tr_ReceiptEMKL
   (Fk_InvoiceEMKL,Fk_Customer,AmountIDR,AmountUSD,SentDate,ReceivedDate,ReceiverName,Notes,CreatorBy,CreatorBranch,CreatorPosition)
 SELECT i.Pk_InvoiceEMKL,i.Fk_Customer,i.TotalIDR,i.TotalUSD,@SentDate,@ReceivedDate,NULLIF(LTRIM(RTRIM(@ReceiverName)),''),
        NULLIF(LTRIM(RTRIM(@Notes)),''),@PIC,@PICBranch,@PICPosition
 FROM dbo.Tr_InvoiceEMKL i JOIN dbo.Ms_Customer c ON c.Pk_Customer=i.Fk_Customer
 WHERE i.Pk_InvoiceEMKL=@FkInvoiceEMKL AND i.IsActive=1;
 IF @@ROWCOUNT=0 THROW 51103,'Active invoice was not found.',1;
END;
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

SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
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

IF NOT EXISTS (SELECT 1 FROM dbo.Sys_Menu WHERE Code_Menu='M130003')
 INSERT dbo.Sys_Menu(Code_Menu,Name_Menu,Title_Menu,Link_Menu,ParentCode_Menu,Level_Menu,
  HasView_Menu,HasAdd_Menu,HasEdit_Menu,HasDelete_Menu,HasPrint_Menu,HasApprove_Menu,
  HasUnApprove_Menu,HasCancel_Menu,HasActive_Menu,HasAdmin_Menu)
 VALUES('M130003','Tanda Terima Customer','Tanda Terima Customer','receipt_emkl_view','M130001',2,1,1,1,0,0,0,0,0,0,0);
ELSE
 UPDATE dbo.Sys_Menu SET HasEdit_Menu=1 WHERE Code_Menu='M130003';
GO

/* Report Pembayaran Tagihan Invoice / Debit Note EMKL */
CREATE OR ALTER PROCEDURE dbo.PaymentEMKL_Report
 @ReportYear smallint,@ReportMonth tinyint,@Status varchar(15)
AS
BEGIN
 SET NOCOUNT ON;
 IF @ReportMonth NOT BETWEEN 1 AND 12 THROW 51301,'Invalid report month.',1;
 IF @Status NOT IN ('LUNAS','BELUM_LUNAS') THROW 51302,'Invalid report status.',1;

 IF @Status='LUNAS'
 BEGIN
  SELECT p.Pk_PaymentEMKL,p.PaymentDate,p.CreatorDate CloseDate,p.PaymentNo,c.Name_Customer CustomerName,
         STRING_AGG(o.Code_OrderEMKL,', ') OrderNumbers,
         STRING_AGG(d.InvoiceNo,', ') InvoiceNumbers,
         p.GrossIDR,p.GrossUSD,p.PPhIDR,p.PPhUSD,p.AdminFeeIDR,p.HasStampDuty,
         p.AmountIDR,p.AmountUSD,p.PaymentMethod,b.Name_Bank BankName,p.Notes
  FROM dbo.Tr_PaymentEMKL p
  JOIN dbo.Tr_PaymentEMKL_Detail d ON d.Fk_PaymentEMKL=p.Pk_PaymentEMKL
  JOIN dbo.Tr_InvoiceEMKL i ON i.Pk_InvoiceEMKL=d.Fk_InvoiceEMKL
  JOIN dbo.Tr_OrderEMKL o ON o.Pk_OrderEMKL=i.Fk_OrderEMKL
  LEFT JOIN dbo.Ms_Bank b ON b.Pk_Bank=p.Fk_Bank
  JOIN dbo.Ms_Customer c ON c.Pk_Customer=p.Fk_Customer
  WHERE p.IsActive=1 AND YEAR(p.PaymentDate)=@ReportYear AND MONTH(p.PaymentDate)=@ReportMonth
  GROUP BY p.Pk_PaymentEMKL,p.PaymentDate,p.CreatorDate,p.PaymentNo,c.Name_Customer,
           p.GrossIDR,p.GrossUSD,p.PPhIDR,p.PPhUSD,p.AdminFeeIDR,p.HasStampDuty,
           p.AmountIDR,p.AmountUSD,p.PaymentMethod,b.Name_Bank,p.Notes
  ORDER BY p.PaymentDate,p.Pk_PaymentEMKL;
 END
 ELSE
 BEGIN
  SELECT i.Pk_InvoiceEMKL,o.Date_OrderDocument DocumentDate,o.ETA_Ship,o.DateOut_Finish FinishDate,
         i.InvoiceDate,r.ReceivedDate,o.Code_OrderEMKL,i.InvoiceNo,i.InvoiceType,c.Name_Customer CustomerName,
         o.AJU_No AJUNo,i.TotalIDR OutstandingIDR,i.TotalUSD OutstandingUSD
  FROM dbo.Tr_InvoiceEMKL i
  JOIN dbo.Tr_OrderEMKL o ON o.Pk_OrderEMKL=i.Fk_OrderEMKL
  JOIN dbo.Ms_Customer c ON c.Pk_Customer=i.Fk_Customer
  LEFT JOIN dbo.Tr_ReceiptEMKL r ON r.Fk_InvoiceEMKL=i.Pk_InvoiceEMKL AND r.IsActive=1
  WHERE i.IsActive=1 AND YEAR(i.InvoiceDate)=@ReportYear AND MONTH(i.InvoiceDate)=@ReportMonth
    AND NOT EXISTS(SELECT 1 FROM dbo.Tr_PaymentEMKL_Detail d JOIN dbo.Tr_PaymentEMKL p ON p.Pk_PaymentEMKL=d.Fk_PaymentEMKL AND p.IsActive=1 WHERE d.Fk_InvoiceEMKL=i.Pk_InvoiceEMKL)
  ORDER BY i.InvoiceDate,i.Pk_InvoiceEMKL;
 END
END;
GO

IF NOT EXISTS(SELECT 1 FROM dbo.Sys_Menu WHERE Code_Menu='M130005')
 INSERT dbo.Sys_Menu(Code_Menu,Name_Menu,Title_Menu,Link_Menu,ParentCode_Menu,Level_Menu,
  HasView_Menu,HasAdd_Menu,HasEdit_Menu,HasDelete_Menu,HasPrint_Menu,HasApprove_Menu,
  HasUnApprove_Menu,HasCancel_Menu,HasActive_Menu,HasAdmin_Menu)
 VALUES('M130005','Report Pembayaran EMKL','Report Pembayaran EMKL','payment_emkl_report','M130001',2,1,0,0,0,1,0,0,0,0,0);
GO
