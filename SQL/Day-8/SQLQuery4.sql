
USE BankFundsTransferDB;
GO

SET DEADLOCK_PRIORITY NORMAL;

BEGIN TRY

    BEGIN TRANSACTION;

    /* LOCK ACCOUNT 1002 */

    UPDATE Accounts
    SET Balance = Balance + 200
    WHERE AccountID = 1002;

    PRINT 'Session B locked Account 1002';

    /* WAIT FOR SESSION A */

    WAITFOR DELAY '00:00:10';


    /* TRY TO LOCK ACCOUNT 1001 */

    UPDATE Accounts
    SET Balance = Balance + 200
    WHERE AccountID = 1001;

    PRINT 'Session B locked Account 1001';

    COMMIT TRANSACTION;

END TRY

BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    PRINT 'Session B error: ' + ERROR_MESSAGE();

END CATCH;
GO
