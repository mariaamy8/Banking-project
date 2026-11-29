-- RUN AS: USER1
SET SERVEROUTPUT ON;

DECLARE
    CURSOR c_trans IS
        SELECT t.TransactionID,
               c.Name            AS CustomerName,
               b.BranchName,
               b.City,
               t.TransDate,
               t.TransactionType,
               t.Amount
        FROM Transactions t
        JOIN Customers c ON t.CustomerID = c.CustomerID
        JOIN Branches  b ON t.BranchID   = b.BranchID
        ORDER BY t.TransactionID;

    v_label VARCHAR2(20);
BEGIN
    DBMS_OUTPUT.PUT_LINE('= BANKING TRANSACTIONS REPORT =');

    FOR rec IN c_trans LOOP
        IF rec.TransactionType = 'DEPOSIT' THEN
            v_label := 'Credit';
        ELSIF rec.TransactionType = 'WITHDRAWAL' THEN
            v_label := 'Debit';
        ELSIF rec.TransactionType = 'TRANSFER' THEN
            v_label := 'Transfer';
        ELSE
            v_label := 'Unknown';
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'ID: '        || rec.TransactionID                  ||
            ' | Customer: ' || rec.CustomerName                 ||
            ' | Branch: '   || rec.BranchName                   ||
            ' | City: '     || rec.City                         ||
            ' | Date: '     || TO_CHAR(rec.TransDate, 'YYYY-MM-DD') ||
            ' | Type: '     || rec.TransactionType              ||
            ' | Amount: '   || rec.Amount                       ||
            ' | Status: '   || v_label
        );
    END LOOP;

    
END;
/