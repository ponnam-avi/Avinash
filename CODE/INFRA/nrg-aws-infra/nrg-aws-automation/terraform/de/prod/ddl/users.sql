-- Create OE App user and grant permissions for application runtime (DML) "username: de_app_dba"
CREATE USER 'de_app_dba'@'%' identified BY 'CQlFskRY>UpLGC+x';
GRANT ALTER, ALTER ROUTINE, CREATE, CREATE ROUTINE, CREATE VIEW, DELETE, DROP, EXECUTE, INDEX, INSERT, SELECT, TRIGGER, UPDATE ON master_index.* TO 'de_app_dba'@'%';
GRANT ALTER, ALTER ROUTINE, CREATE, CREATE ROUTINE, CREATE VIEW, DELETE, DROP, EXECUTE, INDEX, INSERT, SELECT, TRIGGER, UPDATE ON shard01.* TO 'de_app_dba'@'%';
GRANT ALTER, ALTER ROUTINE, CREATE, CREATE ROUTINE, CREATE VIEW, DELETE, DROP, EXECUTE, INDEX, INSERT, SELECT, TRIGGER, UPDATE ON shard02.* TO 'de_app_dba'@'%';
 
-- Create OE App user and grant permissions for application runtime (DML) "username: de_app_user"
CREATE USER 'de_app_user'@'%' identified BY 'zy&WHq6oA=$)iWg&';
GRANT DELETE, INSERT, SELECT, UPDATE, EXECUTE ON master_index.* TO 'de_app_user'@'%';
GRANT DELETE, INSERT, SELECT, UPDATE, EXECUTE ON shard01.* TO 'de_app_user'@'%';
GRANT DELETE, INSERT, SELECT, UPDATE, EXECUTE ON shard02.* TO 'de_app_user'@'%';

-- Create read-only users
CREATE USER 'de_app_devqa_read'@'%' IDENTIFIED BY '<REPLACE_WITH_SECURE_PASSWORD>';
GRANT SELECT, SHOW VIEW ON master_index.* TO 'de_app_devqa_read'@'%';
GRANT SELECT, SHOW VIEW ON shard01.* TO 'de_app_devqa_read'@'%';
GRANT SELECT, SHOW VIEW ON shard02.* TO 'de_app_devqa_read'@'%';