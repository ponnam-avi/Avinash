-- Create OE App user and grant permissions for application runtime (DML) "username: de_app_dba"
CREATE USER 'de_app_dba'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER>';;
GRANT ALTER, ALTER ROUTINE, CREATE, CREATE ROUTINE, CREATE VIEW, DELETE, DROP, EXECUTE, INDEX, INSERT, SELECT, TRIGGER, UPDATE ON master_index.* TO 'de_app_dba'@'%';
GRANT ALTER, ALTER ROUTINE, CREATE, CREATE ROUTINE, CREATE VIEW, DELETE, DROP, EXECUTE, INDEX, INSERT, SELECT, TRIGGER, UPDATE ON shard01.* TO 'de_app_dba'@'%';
GRANT ALTER, ALTER ROUTINE, CREATE, CREATE ROUTINE, CREATE VIEW, DELETE, DROP, EXECUTE, INDEX, INSERT, SELECT, TRIGGER, UPDATE ON shard02.* TO 'de_app_dba'@'%';
 
-- Create OE App user and grant permissions for application runtime (DML) "username: de_app_user"
CREATE USER 'de_app_user'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER>';
GRANT DELETE, INSERT, SELECT, UPDATE, EXECUTE ON master_index.* TO 'de_app_user'@'%';
GRANT DELETE, INSERT, SELECT, UPDATE, EXECUTE ON shard01.* TO 'de_app_user'@'%';
GRANT DELETE, INSERT, SELECT, UPDATE, EXECUTE ON shard02.* TO 'de_app_user'@'%';

-- Create read and write user for scripts
CREATE USER 'de_db_refresh_rwd'@'%' IDENTIFIED BY '<REPLACE_WITH_SECURE_PASSWORD>';
GRANT SELECT, INSERT, UPDATE, DROP ON master_index.* TO 'de_db_refresh_rwd'@'%';
GRANT SELECT, INSERT, UPDATE, DROP ON shard01.* TO 'de_db_refresh_rwd'@'%';
GRANT SELECT, INSERT, UPDATE, DROP ON shard02.* TO 'de_db_refresh_rwd'@'%';