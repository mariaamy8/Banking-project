-- RUN AS: SYS / SYSTEM on PDB
SHOW CON_NAME;

--check if any of the users are still connected
SELECT sid, serial#, username, status, program
FROM v$session
WHERE username IN ('USER1', 'USER2', 'MANAGER_USER');

BEGIN
    FOR u IN (SELECT column_value AS uname
              FROM TABLE(sys.odcivarchar2list('USER1','USER2','MANAGER_USER')))
    LOOP
        BEGIN
            EXECUTE IMMEDIATE 'DROP USER ' || u.uname || ' CASCADE';
        EXCEPTION
            WHEN OTHERS THEN
                IF SQLCODE != -1918 THEN RAISE; END IF;
        END;
    END LOOP;

    BEGIN
        EXECUTE IMMEDIATE 'DROP ROLE MANAGER_ROLE';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -1919 THEN RAISE; END IF;
    END;
END;
/
