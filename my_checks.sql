-- (USER1)
DESC Branches;
DESC Customers;
DESC Transactions;
DESC Transactions_LOG;
SELECT sequence_name FROM user_sequences;

-- (USER1)
SELECT * FROM Branches;
SELECT * FROM Customers;
SELECT * FROM Transactions ORDER BY TransactionID;

-- (USER1)
SELECT * FROM Transactions ORDER BY TransactionID;

-- (SYS/SYSTEM)
SELECT username FROM dba_users WHERE username IN ('USER1','USER2','MANAGER_USER');