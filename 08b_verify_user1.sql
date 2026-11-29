-- RUN AS: USER1

SELECT grantee, table_name, grantor, privilege, grantable
FROM user_tab_privs_made
ORDER BY table_name, privilege;


SELECT *
FROM Transactions_LOG
ORDER BY LogID;