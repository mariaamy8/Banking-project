-- RUN AS: USER1
CREATE OR REPLACE VIEW V_Transactions_DETAILS AS
SELECT t.TransactionID,
       c.Name AS CustomerName,
       b.BranchName,
       b.City,
       t.TransactionType,
       t.Amount,
       t.TransDate
FROM Transactions t
JOIN Customers c ON t.CustomerID = c.CustomerID
JOIN Branches  b ON t.BranchID   = b.BranchID;

CREATE OR REPLACE VIEW V_Transactions_SUMMARY AS
SELECT TransactionType,
       COUNT(*)    AS Total_Transactions,
       SUM(Amount) AS Total_Amount
FROM Transactions
GROUP BY TransactionType;

SELECT * FROM V_Transactions_DETAILS;
SELECT * FROM V_Transactions_SUMMARY;