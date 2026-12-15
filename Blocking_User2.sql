UPDATE USER1.Transactions
SET    Amount = Amount + 10
WHERE  TransactionID = 1;

ROLLBACK;