CREATE DATABASE BankFundsTransferDB;

/* PART 2: DROP OLD TABLES */

DROP TABLE IF EXISTS AccountTransactions;
DROP TABLE IF EXISTS Accounts;
GO


/* PART 3: CREATE ACCOUNTS TABLE */

CREATE TABLE Accounts
(
    AccountID INT PRIMARY KEY,
    AccountHolder VARCHAR(100) NOT NULL,
    Balance DECIMAL(15,2) NOT NULL,
    AccountStatus VARCHAR(20) NOT NULL,

    CONSTRAINT CK_Accounts_Balance
        CHECK (Balance >= 0),

    CONSTRAINT CK_Accounts_Status
        CHECK (AccountStatus IN ('Active', 'Inactive', 'Blocked'))
);


/* PART 4: CREATE TRANSACTION TABLE */

CREATE TABLE AccountTransactions
(
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL,
    TransactionDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    TransactionType VARCHAR(30) NOT NULL,
    Amount DECIMAL(15,2) NOT NULL,
    ReferenceNo VARCHAR(50),
    Description VARCHAR(200),

    FOREIGN KEY (AccountID)
        REFERENCES Accounts(AccountID)
);
GO


/* PART 5: INSERT SAMPLE ACCOUNTS */

INSERT INTO Accounts
(AccountID, AccountHolder, Balance, AccountStatus)
VALUES
(1001, 'Arun Kumar', 10000.00, 'Active'),
(1002, 'Priya Sharma', 5000.00, 'Active'),
(1003, 'Karthik Raj', 8000.00, 'Active'),
(1004, 'Divya R', 3000.00, 'Inactive'),
(1005, 'Rahul Verma', 12000.00, 'Blocked');

GO


/* VERIFY ACCOUNT DATA */

SELECT * FROM Accounts;


/* =========================================================
   TASK 1: SAFE MONEY TRANSFER
   BEGIN TRANSACTION, COMMIT, ROLLBACK,
   TRY...CATCH AND THROW
   ========================================================= */


/* CREATE TRANSFER PROCEDURE */

CREATE OR ALTER PROCEDURE TransferFunds
    @FromAccountID INT,
    @ToAccountID INT,
    @TransferAmount DECIMAL(15,2),
    @ForceFailure BIT = 0
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE
        @FirstAccountID INT,
        @SecondAccountID INT,
        @FirstBalance DECIMAL(15,2),
        @SecondBalance DECIMAL(15,2),
        @FirstStatus VARCHAR(20),
        @SecondStatus VARCHAR(20),
        @SourceBalance DECIMAL(15,2),
        @SourceStatus VARCHAR(20),
        @DestinationStatus VARCHAR(20);

    BEGIN TRY

        /* VALIDATE INPUT */

        IF @TransferAmount <= 0
            THROW 50001, 'Transfer amount must be greater than zero.', 1;

        IF @FromAccountID = @ToAccountID
            THROW 50002, 'Source and destination accounts must be different.', 1;


        BEGIN TRANSACTION;


        /*
          LOCK BOTH ACCOUNTS IN ASCENDING ACCOUNT ID ORDER.
          This helps reduce deadlock risk.
        */

        SET @FirstAccountID =
            CASE
                WHEN @FromAccountID < @ToAccountID
                THEN @FromAccountID
                ELSE @ToAccountID
            END;

        SET @SecondAccountID =
            CASE
                WHEN @FromAccountID < @ToAccountID
                THEN @ToAccountID
                ELSE @FromAccountID
            END;


        /* LOCK AND READ FIRST ACCOUNT */

        SELECT
            @FirstBalance = Balance,
            @FirstStatus = AccountStatus
        FROM Accounts WITH (UPDLOCK, HOLDLOCK)
        WHERE AccountID = @FirstAccountID;


        IF @FirstBalance IS NULL
            THROW 50003, 'First account does not exist.', 1;


        /* LOCK AND READ SECOND ACCOUNT */

        SELECT
            @SecondBalance = Balance,
            @SecondStatus = AccountStatus
        FROM Accounts WITH (UPDLOCK, HOLDLOCK)
        WHERE AccountID = @SecondAccountID;


        IF @SecondBalance IS NULL
            THROW 50004, 'Second account does not exist.', 1;


        /* IDENTIFY SOURCE AND DESTINATION STATUS */

        IF @FromAccountID = @FirstAccountID
        BEGIN
            SET @SourceBalance = @FirstBalance;
            SET @SourceStatus = @FirstStatus;
            SET @DestinationStatus = @SecondStatus;
        END
        ELSE
        BEGIN
            SET @SourceBalance = @SecondBalance;
            SET @SourceStatus = @SecondStatus;
            SET @DestinationStatus = @FirstStatus;
        END;


        /* VALIDATE ACCOUNT STATUS */

        IF @SourceStatus <> 'Active'
            THROW 50005, 'Source account is not active.', 1;

        IF @DestinationStatus <> 'Active'
            THROW 50006, 'Destination account is not active.', 1;


        /* VALIDATE AVAILABLE BALANCE */

        IF @SourceBalance < @TransferAmount
            THROW 50007, 'Insufficient account balance.', 1;


        /* DEBIT SOURCE ACCOUNT */

        UPDATE Accounts
        SET Balance = Balance - @TransferAmount
        WHERE AccountID = @FromAccountID;


        /* CREDIT DESTINATION ACCOUNT */

        UPDATE Accounts
        SET Balance = Balance + @TransferAmount
        WHERE AccountID = @ToAccountID;


        /* RECORD BOTH SIDES OF THE TRANSFER */

        INSERT INTO AccountTransactions
        (
            AccountID,
            TransactionType,
            Amount,
            ReferenceNo,
            Description
        )
        VALUES
        (
            @FromAccountID,
            'Debit',
            -@TransferAmount,
            'TRANSFER',
            'Money transferred to another account'
        ),
        (
            @ToAccountID,
            'Credit',
            @TransferAmount,
            'TRANSFER',
            'Money received from another account'
        );


        COMMIT TRANSACTION;

        PRINT 'Transfer completed successfully.';

    END TRY

    BEGIN CATCH

        IF XACT_STATE() <> 0
        BEGIN
            ROLLBACK TRANSACTION;
        END;

        PRINT 'Transfer failed.';
        THROW;

    END CATCH
END;
GO


/* TEST SUCCESSFUL TRANSFER */

EXEC TransferFunds
    @FromAccountID = 1001,
    @ToAccountID = 1002,
    @TransferAmount = 1000.00;

SELECT * FROM Accounts;

SELECT * FROM AccountTransactions;

GO


/* =========================================================
   TASK 2: FORCE FAILURE AFTER DEBIT
   DEMONSTRATE ROLLBACK USING XACT_STATE()
   ========================================================= */


/* CREATE PROCEDURE FOR ROLLBACK DEMONSTRATION */

CREATE OR ALTER PROCEDURE TestTransferRollback
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY

        BEGIN TRANSACTION;

        /* DEBIT ACCOUNT 1001 */

        UPDATE Accounts
        SET Balance = Balance - 500
        WHERE AccountID = 1001
          AND AccountStatus = 'Active';

        IF @@ROWCOUNT = 0
            THROW 50010, 'Source account unavailable.', 1;


        PRINT 'Debit completed inside transaction.';


        /* FORCE AN ERROR AFTER DEBIT */

        THROW 50011, 'Simulated failure after debit.', 1;


        /* THIS CREDIT WILL NOT EXECUTE */

        UPDATE Accounts
        SET Balance = Balance + 500
        WHERE AccountID = 1002;


        COMMIT TRANSACTION;

    END TRY

    BEGIN CATCH

        PRINT 'Error occurred. Entering CATCH block.';

        PRINT 'XACT_STATE value: '
            + CAST(XACT_STATE() AS VARCHAR(10));

        IF XACT_STATE() = -1
        BEGIN
            PRINT 'Transaction is uncommittable. Rolling back.';
            ROLLBACK TRANSACTION;
        END

        ELSE IF XACT_STATE() = 1
        BEGIN
            PRINT 'Transaction is active. Rolling back.';
            ROLLBACK TRANSACTION;
        END;

        ELSE
        BEGIN
            PRINT 'No active transaction.';
        END;

        PRINT 'Rollback completed.';

        THROW;

    END CATCH
END;
GO


/* CAPTURE BALANCES BEFORE FAILURE */

SELECT
    AccountID,
    AccountHolder,
    Balance
INTO #BeforeRollback
FROM Accounts
WHERE AccountID IN (1001, 1002);


/* EXECUTE AND CATCH THE EXPECTED ERROR */

BEGIN TRY

    EXEC TestTransferRollback;

END TRY

BEGIN CATCH

    PRINT 'Expected failure caught by caller: '
        + ERROR_MESSAGE();

END CATCH;


/* DISPLAY BALANCES AFTER ROLLBACK */

SELECT
    a.AccountID,
    a.AccountHolder,
    b.Balance AS BalanceBefore,
    a.Balance AS BalanceAfter,
    CASE
        WHEN a.Balance = b.Balance
        THEN 'Rollback Successful'
        ELSE 'Balance Changed'
    END AS RollbackResult
FROM Accounts a
INNER JOIN #BeforeRollback b
    ON a.AccountID = b.AccountID;

DROP TABLE #BeforeRollback;

GO


/* =========================================================
   TASK 3: SAVE TRANSACTION
   ROLLBACK ONLY FEE POSTING
   RETAIN SUCCESSFUL MONEY TRANSFER
   ========================================================= */

SET XACT_ABORT OFF;

BEGIN TRY

    BEGIN TRANSACTION;

    /* TRANSFER 500 FROM ACCOUNT 1001 TO 1002 */

    UPDATE Accounts
    SET Balance = Balance - 500
    WHERE AccountID = 1001
      AND AccountStatus = 'Active';

    IF @@ROWCOUNT = 0
        THROW 50020, 'Source account is unavailable.', 1;


    UPDATE Accounts
    SET Balance = Balance + 500
    WHERE AccountID = 1002
      AND AccountStatus = 'Active';

    IF @@ROWCOUNT = 0
        THROW 50021, 'Destination account is unavailable.', 1;


    /* RECORD SUCCESSFUL TRANSFER */

    INSERT INTO AccountTransactions
    (AccountID, TransactionType, Amount, ReferenceNo, Description)
    VALUES
    (1001, 'Debit', -500, 'SAVEPOINT-TRF', 'Transfer debit'),
    (1002, 'Credit', 500, 'SAVEPOINT-TRF', 'Transfer credit');


    PRINT 'Money transfer completed inside transaction.';


    /* CREATE SAVEPOINT */

    SAVE TRANSACTION FeePosting;


    BEGIN TRY

        /* ATTEMPT FEE POSTING */

        INSERT INTO AccountTransactions
        (
            AccountID,
            TransactionType,
            Amount,
            ReferenceNo,
            Description
        )
        VALUES
        (
            1001,
            'Fee',
            -25,
            'SAVEPOINT-FEE',
            'Transfer service fee'
        );


        /* FORCE FEE POSTING FAILURE */

        THROW 50022, 'Simulated fee posting failure.', 1;


    END TRY

    BEGIN CATCH

        PRINT 'Fee posting failed: ' + ERROR_MESSAGE();

        IF XACT_STATE() = 1
        BEGIN
            ROLLBACK TRANSACTION FeePosting;

            PRINT 'Only fee posting has been rolled back.';
        END
        ELSE
        BEGIN
            THROW;
        END

    END CATCH;


    /* COMMIT MAIN TRANSFER */

    COMMIT TRANSACTION;

    PRINT 'Main transfer committed successfully.';

END TRY

BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    PRINT 'Main transaction failed.';
    THROW;

END CATCH;

GO


/* VERIFY TRANSFER AND FEE RESULT */

SELECT * FROM Accounts;

SELECT *
FROM AccountTransactions
WHERE ReferenceNo IN ('SAVEPOINT-TRF', 'SAVEPOINT-FEE');

GO
