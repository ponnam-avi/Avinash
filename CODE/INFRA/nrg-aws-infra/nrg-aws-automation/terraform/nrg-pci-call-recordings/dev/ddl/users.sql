USE call_retrieval_db;

-- Create OE App DBA user and grant permissions for managing DDL "username: call_retrieval_app_dba"
CREATE USER 'call_retrieval_app_dba'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER>';
GRANT CREATE, ALTER, DELETE, INSERT, SELECT, UPDATE, ALTER, DROP, CREATE ROUTINE, ALTER ROUTINE, EXECUTE, TRIGGER ON call_retrieval_db.* TO 'call_retrieval_app_dba'@'%';
--GRANT SELECT ON mysql.proc TO 'call_retrieval_app_dba'@'%';

-- Create OE App user and grant permissions for application runtime (DML) "username: call_retrieval_app_user"
CREATE USER 'call_retrieval_app_user'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER>';
GRANT DELETE, INSERT, SELECT, UPDATE, EXECUTE ON call_retrieval_db.* TO 'call_retrieval_app_user'@'%';
--GRANT SELECT ON mysql.proc TO 'call_retrieval_app_user'@'%';

