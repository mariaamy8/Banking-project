-- RUN AS: USER2

INSERT INTO USER1.Transactions (TransactionID, CustomerID, BranchID, TransDate, TransactionType, Amount)
VALUES (USER1.SEQ_TRANS.NEXTVAL, 2, 1, SYSDATE - 1, 'DEPOSIT',     7000);
INSERT INTO USER1.Transactions (TransactionID, CustomerID, BranchID, TransDate, TransactionType, Amount)
VALUES (USER1.SEQ_TRANS.NEXTVAL, 3, 2, SYSDATE - 1, 'WITHDRAWAL',  2500);
INSERT INTO USER1.Transactions (TransactionID, CustomerID, BranchID, TransDate, TransactionType, Amount)
VALUES (USER1.SEQ_TRANS.NEXTVAL, 4, 3, SYSDATE - 1, 'TRANSFER',    1800);
INSERT INTO USER1.Transactions (TransactionID, CustomerID, BranchID, TransDate, TransactionType, Amount)
VALUES (USER1.SEQ_TRANS.NEXTVAL, 5, 4, SYSDATE - 1, 'DEPOSIT',    11000);
INSERT INTO USER1.Transactions (TransactionID, CustomerID, BranchID, TransDate, TransactionType, Amount)
VALUES (USER1.SEQ_TRANS.NEXTVAL, 2, 5, SYSDATE - 1, 'WITHDRAWAL',  3200);

GRANT SELECT ON USER1.Branches TO MANAGER_USER;

COMMIT;