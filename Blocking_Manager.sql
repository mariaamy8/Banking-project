SELECT username, sid, serial#, status, event, blocking_session,
       CASE
         WHEN blocking_session IS NOT NULL THEN 'WAITING SESSION'
         ELSE 'BLOCKER SESSION'
       END AS lock_role
FROM   v$session
WHERE  username IN ('USER1', 'USER2')
ORDER  BY blocking_session NULLS FIRST;