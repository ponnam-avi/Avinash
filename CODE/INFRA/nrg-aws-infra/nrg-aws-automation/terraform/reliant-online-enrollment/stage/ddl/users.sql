USE reliant_oe_db;

-- Create OE App DBA user and grant permissions for managing DDL "username: oe_app"
CREATE USER 'oe_app'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER';
GRANT CREATE, ALTER, DELETE, INSERT, SELECT, UPDATE, CREATE ROUTINE, ALTER ROUTINE, EXECUTE ON reliant_oe_db.* TO 'oe_app'@'%';
GRANT SELECT ON mysql.proc TO 'oe_app'@'%';

-- Create OE App user and grant permissions for application runtime (DML) "username: oe_app_user"
CREATE USER 'oe_app_user'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER';
GRANT DELETE, INSERT, SELECT, UPDATE, EXECUTE ON reliant_oe_db.* TO 'oe_app_user'@'%';
GRANT SELECT ON mysql.proc TO 'oe_app_user'@'%';

-- Create IRW application user and grant permissions "username: irw_user"
CREATE USER 'irw_user'@'%' IDENTIFIED BY 'REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER';
GRANT INSERT, SELECT, UPDATE ON reliant_oe_db.* TO 'irw_user'@'%';
