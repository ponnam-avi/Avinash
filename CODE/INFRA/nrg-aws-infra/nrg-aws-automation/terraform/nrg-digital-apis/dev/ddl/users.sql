USE nrg_digital_api_oe_db;

-- Create OE App DBA user and grant permissions for managing DDL "username: oe_app_dba"
CREATE USER 'oe_app_dba'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER';
GRANT ALTER, ALTER ROUTINE, CREATE, CREATE ROUTINE, CREATE VIEW, DELETE, DROP, EXECUTE, INDEX, INSERT, SELECT, TRIGGER, UPDATE ON nrg_digital_api_oe_db.* TO 'oe_app_dba'@'%';
GRANT SELECT ON mysql.proc TO 'oe_app_dba'@'%';

-- Create OE App user and grant permissions for application runtime (DML) "username: oe_app_user"
CREATE USER 'oe_app_user'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER';
GRANT DELETE, INSERT, SELECT, UPDATE, EXECUTE ON nrg_digital_api_oe_db.* TO 'oe_app_user'@'%';
GRANT SELECT ON mysql.proc TO 'oe_app_user'@'%';

-- Create IRW application user and grant permissions "username: oe_irw_user"
CREATE USER 'oe_irw_user'@'%' IDENTIFIED BY 'REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER';
GRANT DELETE, DROP, EXECUTE, INSERT, SELECT, UPDATE ON nrg_digital_api_oe_db.* TO 'oe_irw_user'@'%';

-- Create read-only users
CREATE USER 'oe_dw_read'@'%' IDENTIFIED BY '<REPLACE_WITH_SECURE_PASSWORD>';
CREATE USER 'oe_biz_read'@'%' IDENTIFIED BY '<REPLACE_WITH_SECURE_PASSWORD>';
CREATE USER 'rds_dl_read'@'%' IDENTIFIED BY '<REPLACE_WITH_SECURE_PASSWORD>';

-- Grant read access to nrg_digital_api_oe_db schema
GRANT SELECT, SHOW VIEW ON nrg_digital_api_oe_db.* TO 'oe_dw_read'@'%';
GRANT SELECT, SHOW VIEW ON nrg_digital_api_oe_db.* TO 'oe_biz_read'@'%';
GRANT SELECT, SHOW VIEW ON nrg_digital_api_oe_db.* TO 'rds_dl_read'@'%';
