-- RUN AS: USER1
INSERT INTO Transactions (TransactionID, CustomerID, BranchID, TransDate, TransactionType, Amount)
VALUES (SEQ_TRANS.NEXTVAL, 4, 2, SYSDATE, 'DEPOSIT', 1500);

UPDATE Transactions
SET Amount = Amount + 500
WHERE TransactionID = 1;

COMMIT;

SELECT * FROM Transactions_LOG ORDER BY LogID;
