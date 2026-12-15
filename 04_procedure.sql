-- RUN AS: USER1
CREATE OR REPLACE PROCEDURE REGISTER_TRANSACTION (
    p_branch_id   IN NUMBER,
    p_customer_id IN NUMBER,
    p_type        IN VARCHAR2,
    p_amount      IN NUMBER
) IS
    v_type           VARCHAR2(20);
    v_branch_count   NUMBER;
    v_daily_limit    Customers.DailyLimit%TYPE;
    v_today_outgoing NUMBER;
BEGIN
    v_type := UPPER(TRIM(p_type));

    
    IF p_amount IS NULL OR p_amount <= 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Transaction amount must be greater than 0.');
    END IF;

   
    IF v_type IS NULL OR v_type NOT IN ('DEPOSIT', 'WITHDRAWAL', 'TRANSFER') THEN
        RAISE_APPLICATION_ERROR(-20003, 'Invalid transaction type. Allowed: DEPOSIT, WITHDRAWAL, TRANSFER.');
    END IF;

    
    SELECT COUNT(*)
    INTO v_branch_count
    FROM Branches
    WHERE BranchID = p_branch_id;

    IF v_branch_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Branch ID ' || p_branch_id || ' does not exist.');
    END IF;

    BEGIN
        SELECT DailyLimit
        INTO v_daily_limit
        FROM Customers
        WHERE CustomerID = p_customer_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20005, 'Customer ID ' || p_customer_id || ' does not exist.');
    END;

    
    IF v_type IN ('WITHDRAWAL', 'TRANSFER') THEN
        SELECT NVL(SUM(Amount), 0)
        INTO v_today_outgoing
        FROM Transactions
        WHERE CustomerID = p_customer_id
          AND TransactionType IN ('WITHDRAWAL', 'TRANSFER')
          AND TRUNC(TransDate) = TRUNC(SYSDATE);

        IF (v_today_outgoing + p_amount) > v_daily_limit THEN
            RAISE_APPLICATION_ERROR(
                -20001,
                'Daily limit exceeded. Limit: ' || v_daily_limit ||
                ', Today outgoing: ' || v_today_outgoing ||
                ', Requested: ' || p_amount
            );
        END IF;
    END IF;

    
    INSERT INTO Transactions (TransactionID, CustomerID, BranchID, TransDate, TransactionType, Amount)
    VALUES (SEQ_TRANS.NEXTVAL, p_customer_id, p_branch_id, SYSDATE, v_type, p_amount);
END;
/