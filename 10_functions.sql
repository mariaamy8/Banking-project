-- RUN AS: USER1
SET SERVEROUTPUT ON;

CREATE OR REPLACE FUNCTION fn_avg_amount_by_city(p_city IN VARCHAR2)
RETURN NUMBER IS
  v_avg NUMBER;
BEGIN
  SELECT ROUND(NVL(AVG(t.Amount), 0), 2)
  INTO v_avg
  FROM Transactions t
  JOIN Branches b ON t.BranchID = b.BranchID
  WHERE UPPER(b.City) = UPPER(TRIM(p_city));
  RETURN v_avg;
END;
/

CREATE OR REPLACE FUNCTION fn_total_by_customer(p_customer_id IN NUMBER)
RETURN NUMBER IS
  v_total NUMBER;
BEGIN
  SELECT NVL(SUM(Amount), 0)
  INTO v_total
  FROM Transactions
  WHERE CustomerID = p_customer_id;
  RETURN v_total;
END;
/

CREATE OR REPLACE FUNCTION fn_top_customer
RETURN VARCHAR2 IS
  v_name Customers.Name%TYPE;
BEGIN
  SELECT Name INTO v_name FROM (
    SELECT c.CustomerID, c.Name
    FROM Customers c
    JOIN Transactions t ON t.CustomerID = c.CustomerID
    GROUP BY c.CustomerID, c.Name
    ORDER BY SUM(t.Amount) DESC, c.CustomerID ASC
    FETCH FIRST 1 ROW ONLY
  );
  RETURN v_name;
EXCEPTION
  WHEN NO_DATA_FOUND THEN RETURN NULL;
END;
/

SELECT fn_avg_amount_by_city('Cairo') AS avg_cairo FROM dual;
SELECT fn_avg_amount_by_city('cairo') AS avg_case_test FROM dual;
SELECT fn_avg_amount_by_city('Aswan') AS avg_empty_city FROM dual;
SELECT fn_total_by_customer(2) AS total_cust_2 FROM dual;
SELECT fn_total_by_customer(1) AS total_cust_1 FROM dual;
SELECT fn_total_by_customer(999) AS total_invalid FROM dual;
SELECT fn_top_customer() AS top_customer FROM dual;