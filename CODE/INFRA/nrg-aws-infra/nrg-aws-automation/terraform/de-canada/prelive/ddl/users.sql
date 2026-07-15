USE de_canada_db;
-- Note: this script is the record of manual run and identical in all the environment. 
-- Create OE App DBA user and grant permissions for managing DDL "username: de_canada_app"
CREATE USER 'de_canada_app'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER>';
GRANT CREATE, ALTER, DELETE, INSERT, SELECT, UPDATE, ALTER, DROP, CREATE ROUTINE, ALTER ROUTINE, EXECUTE, TRIGGER ON de_canada_db.* TO 'de_canada_app'@'%';
GRANT SELECT ON mysql.proc TO 'de_canada_app'@'%';

-- Create OE App user and grant permissions for application runtime (DML) "username: de_canada_app_user"
CREATE USER 'de_canada_app_user'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER>';
GRANT DELETE, INSERT, SELECT, UPDATE, EXECUTE ON de_canada_db.* TO 'de_canada_app_user'@'%';
GRANT SELECT ON mysql.proc TO 'de_canada_app_user'@'%';

-- Create IRW application user and grant permissions "username: irw_user"
CREATE USER 'irw_user'@'%' IDENTIFIED BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER>';
GRANT INSERT, SELECT, UPDATE, DELETE, EXECUTE ON de_canada_db.* TO 'irw_user'@'%';
GRANT ALTER, DROP ON  de_canada_db.DEAB_SITES_PENDING_OS to 'irw_user'@'%';
GRANT ALTER, DROP ON  de_canada_db.DEAB_SITE_CATALOG_STAGING to 'irw_user'@'%';
GRANT ALTER, DROP ON  de_canada_db.ZET_TFN_PROMO  to 'irw_user'@'%';
GRANT ALTER, DROP ON  de_canada_db.DEAB_SITE_CATALOG to 'irw_user'@'%';

-- Create OE App user and grant permissions for application runtime (DML) "username: de_canada_db_readonly_user"
CREATE USER 'de_canada_db_readonly_user'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER>';
GRANT SELECT ON de_canada_db.* TO 'de_canada_db_readonly_user'@'%';
GRANT SELECT ON mysql.proc TO 'de_canada_db_readonly_user'@'%';