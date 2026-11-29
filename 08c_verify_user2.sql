-- RUN AS: USER2

SELECT owner, table_name, grantor, privilege, grantable
FROM user_tab_privs_recd
ORDER BY table_name, privilege;


SELECT username, privilege, admin_option
FROM user_sys_privs
ORDER BY privilege;