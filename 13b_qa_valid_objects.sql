-- RUN AS: USER1
SELECT object_name, object_type, status
FROM user_objects
WHERE object_type IN ('FUNCTION', 'PROCEDURE', 'VIEW', 'TRIGGER')
ORDER BY object_type, object_name;