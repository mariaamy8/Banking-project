-- RUN AS: USER1
CREATE OR REPLACE TRIGGER trg_transactions_log
AFTER INSERT OR UPDATE ON Transactions
FOR EACH ROW
DECLARE
    v_action VARCHAR2(20);
BEGIN
    IF INSERTING THEN
        v_action := 'INSERT';
    ELSIF UPDATING THEN
        v_action := 'UPDATE';
    END IF;

    INSERT INTO Transactions_LOG (LogID, TransactionID, ActionType, ActionTime)
    VALUES (SEQ_LOG.NEXTVAL, :NEW.TransactionID, v_action, SYSDATE);
END;
/