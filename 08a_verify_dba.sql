-- RUN AS: SYS / SYSTEM on PDB
SHOW CON_NAME;


SELECT grantee, privilege, admin_option
FROM dba_sys_privs
WHERE grantee IN ('MANAGER_ROLE', 'MANAGER_USER', 'USER1', 'USER2')
ORDER BY grantee, privilege;


SELECT grantee, granted_role, admin_option, default_role
FROM dba_role_privs
WHERE grantee = 'MANAGER_USER';


SELECT grantee, owner, table_name, grantor, privilege, grantable
FROM dba_tab_privs
WHERE grantee IN ('MANAGER_ROLE', 'MANAGER_USER')
ORDER BY grantee, table_name;


SELECT username, account_status, default_tablespace
FROM dba_users
WHERE username IN ('MANAGER_USER', 'USER1', 'USER2')
ORDER BY username;