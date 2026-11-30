-- RUN AS: USER1

INSERT INTO Branches (BranchID, BranchName, City, ServiceFee) VALUES (SEQ_BRANCH.NEXTVAL, 'Cairo Main',    'Cairo',      25);
INSERT INTO Branches (BranchID, BranchName, City, ServiceFee) VALUES (SEQ_BRANCH.NEXTVAL, 'Nasr City',     'Cairo',      20);
INSERT INTO Branches (BranchID, BranchName, City, ServiceFee) VALUES (SEQ_BRANCH.NEXTVAL, 'Giza Branch',   'Giza',       15);
INSERT INTO Branches (BranchID, BranchName, City, ServiceFee) VALUES (SEQ_BRANCH.NEXTVAL, 'Alex Corniche', 'Alexandria', 30);
INSERT INTO Branches (BranchID, BranchName, City, ServiceFee) VALUES (SEQ_BRANCH.NEXTVAL, 'Mansoura',      'Mansoura',   10);

INSERT INTO Customers (CustomerID, Name, Phone, DailyLimit) VALUES (SEQ_CUSTOMER.NEXTVAL, 'Ahmed Ali',     '01000000001', 5000);
INSERT INTO Customers (CustomerID, Name, Phone, DailyLimit) VALUES (SEQ_CUSTOMER.NEXTVAL, 'Sara Hassan',   '01000000002', 50000);
INSERT INTO Customers (CustomerID, Name, Phone, DailyLimit) VALUES (SEQ_CUSTOMER.NEXTVAL, 'Omar Khaled',   '01000000003', 20000);
INSERT INTO Customers (CustomerID, Name, Phone, DailyLimit) VALUES (SEQ_CUSTOMER.NEXTVAL, 'Mona Samir',    '01000000004', 10000);
INSERT INTO Customers (CustomerID, Name, Phone, DailyLimit) VALUES (SEQ_CUSTOMER.NEXTVAL, 'Youssef Adel',  '01000000005', 30000);

INSERT INTO Transactions (TransactionID, CustomerID, BranchID, TransDate, TransactionType, Amount)
VALUES (SEQ_TRANS.NEXTVAL, 2, 1, SYSDATE - 5, 'DEPOSIT',    12000);
INSERT INTO Transactions (TransactionID, CustomerID, BranchID, TransDate, TransactionType, Amount)
VALUES (SEQ_TRANS.NEXTVAL, 3, 3, SYSDATE - 4, 'WITHDRAWAL',  3500);
INSERT INTO Transactions (TransactionID, CustomerID, BranchID, TransDate, TransactionType, Amount)
VALUES (SEQ_TRANS.NEXTVAL, 4, 2, SYSDATE - 4, 'TRANSFER',    2000);
INSERT INTO Transactions (TransactionID, CustomerID, BranchID, TransDate, TransactionType, Amount)
VALUES (SEQ_TRANS.NEXTVAL, 5, 4, SYSDATE - 3, 'DEPOSIT',     9000);
INSERT INTO Transactions (TransactionID, CustomerID, BranchID, TransDate, TransactionType, Amount)
VALUES (SEQ_TRANS.NEXTVAL, 2, 5, SYSDATE - 3, 'WITHDRAWAL',  4000);
INSERT INTO Transactions (TransactionID, CustomerID, BranchID, TransDate, TransactionType, Amount)
VALUES (SEQ_TRANS.NEXTVAL, 3, 1, SYSDATE - 2, 'DEPOSIT',     6500);

COMMIT;