SET XACT_ABORT ON;
GO

CREATE OR ALTER PROCEDURE dbo.PrePosting_RetrievebyFilter
    @dtDate datetime,
    @dtEndDate datetime,
    @CodeForm varchar(25),
    @TransactionNo varchar(25)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT *
    FROM dbo.PrePosting WITH (NOLOCK)
    WHERE PrePostTransactionDate >= @dtDate
      AND PrePostTransactionDate < DATEADD(day, 1, @dtEndDate)
      AND (NULLIF(@CodeForm, '') IS NULL OR PrePostCodeForm = @CodeForm)
      AND (NULLIF(@TransactionNo, '') IS NULL OR PrePostTransactionNo = @TransactionNo)
      AND PrePostType = '0';
END;
GO

CREATE OR ALTER PROCEDURE dbo.PrePosting_Posting
    @Form varchar(25),
    @TransactionNo varchar(25),
    @CustomerCode varchar(10),
    @Description varchar(100),
    @Inputby varchar(15)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRANSACTION;

    IF EXISTS (
        SELECT 1
        FROM dbo.PrePosting WITH (UPDLOCK, HOLDLOCK)
        WHERE PrePostCodeForm = @Form
          AND PrePostTransactionNo = @TransactionNo
          AND PrePostCustomerCode = @CustomerCode
          AND PrePostType = '0'
    )
    BEGIN
        DECLARE @Counter int,
                @First varchar(25),
                @Middle varchar(25),
                @Last varchar(25),
                @JournalNo varchar(25);

        UPDATE dbo.Ms_Counter WITH (UPDLOCK, HOLDLOCK)
        SET @Counter = Counter = Counter + 1,
            @First = First,
            @Middle = Middle,
            @Last = Last
        WHERE Module = 'Automatic Journal';

        IF @Counter IS NULL
            THROW 50001, 'Automatic Journal counter is not configured.', 1;

        SET @JournalNo = RTRIM(@First)
            + LEFT(ISNULL(@Middle, ''), CASE WHEN LEN(ISNULL(@Middle, '')) > LEN(CONVERT(varchar(20), @Counter)) THEN LEN(@Middle) - LEN(CONVERT(varchar(20), @Counter)) ELSE 0 END)
            + CONVERT(varchar(20), @Counter)
            + RTRIM(ISNULL(@Last, ''));

        INSERT dbo.AcctJournal
            (AcctJournalNo, AcctJournalDate, AcctPrePostIndex, AcctRefNo,
             AcctClientCode, AcctCode, AcctDescription, AcctDebit, AcctCredit, AcctType)
        SELECT @JournalNo, PrePostTransactionDate, PrePostIndex, PrePostTransactionNo,
               PrePostCustomerCode, PrePostCOACode, PrePostDescription,
               PrePostDebet, PrePostCredit, 'A'
        FROM dbo.PrePosting
        WHERE PrePostCodeForm = @Form
          AND PrePostTransactionNo = @TransactionNo
          AND PrePostCustomerCode = @CustomerCode
          AND PrePostType = '0';

        UPDATE dbo.PrePosting
        SET PrePostType = '1',
            PrePostInputby = @Inputby,
            PrePostJournalNo = @JournalNo,
            PrePostDescription = COALESCE(NULLIF(@Description, ''), PrePostDescription)
        WHERE PrePostCodeForm = @Form
          AND PrePostTransactionNo = @TransactionNo
          AND PrePostCustomerCode = @CustomerCode
          AND PrePostType = '0';
    END;

    COMMIT TRANSACTION;
END;
GO
