-- RUN AS: USER1
SELECT b.BranchID,
       b.BranchName,
       b.City,
       b.ServiceFee,
       COUNT(t.TransactionID)                AS Total_Transactions,
       NVL(SUM(t.Amount), 0)                 AS Total_Trans_Amount,
       COUNT(t.TransactionID) * b.ServiceFee AS Total_Service_Fee_Revenue
FROM Branches b
LEFT JOIN Transactions t ON b.BranchID = t.BranchID
GROUP BY b.BranchID, b.BranchName, b.City, b.ServiceFee
ORDER BY Total_Trans_Amount DESC, b.BranchID ASC;