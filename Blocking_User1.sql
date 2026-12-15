UPDATE Transactions
SET    Amount = Amount + 10
WHERE  TransactionID = 1;

COMMIT;