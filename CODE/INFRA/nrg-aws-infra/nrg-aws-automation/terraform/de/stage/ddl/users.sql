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

-- Create read-only users
CREATE USER 'de_app_devqa_read'@'%' IDENTIFIED BY '<REPLACE_WITH_SECURE_PASSWORD>';
GRANT SELECT, SHOW VIEW ON master_index.* TO 'de_app_devqa_read'@'%';
GRANT SELECT, SHOW VIEW ON shard01.* TO 'de_app_devqa_read'@'%';
GRANT SELECT, SHOW VIEW ON shard02.* TO 'de_app_devqa_read'@'%';

-- Create read and write user for scripts
CREATE USER 'de_db_refresh_rwd'@'%' IDENTIFIED BY '<REPLACE_WITH_SECURE_PASSWORD>';
GRANT SELECT, INSERT, UPDATE, DROP ON master_index.* TO 'de_db_refresh_rwd'@'%';
GRANT SELECT, INSERT, UPDATE, DROP ON shard01.* TO 'de_db_refresh_rwd'@'%';
GRANT SELECT, INSERT, UPDATE, DROP ON shard02.* TO 'de_db_refresh_rwd'@'%';

-- =============================================================================
-- CREATE PERFORMANCE MONITORING USER
-- =============================================================================

-- Option 1: Create user that can connect from any host
CREATE USER 'perf_monitor'@'%' IDENTIFIED BY '<REPLACE_WITH_SECURE_PASSWORD>';

GRANT SELECT, SHOW VIEW ON master_index.* TO 'perf_monitor'@'%';
GRANT SELECT, SHOW VIEW ON shard01.* TO 'perf_monitor'@'%';
GRANT SELECT, SHOW VIEW ON shard02.* TO 'perf_monitor'@'%';


-- Option 2: Create user that can only connect from specific host/IP
CREATE USER 'perf_monitor'@'localhost' IDENTIFIED BY '<REPLACE_WITH_SECURE_PASSWORD>';
CREATE USER 'perf_monitor'@'10.0.1.100' IDENTIFIED BY '<REPLACE_WITH_SECURE_PASSWORD>';

-- =============================================================================
-- GRANT READ-ONLY PERMISSIONS
-- =============================================================================
-- 1. SELECT permissions on information_schema (contains table/index metadata)
GRANT SELECT ON information_schema.* TO 'perf_monitor'@'%';

-- 2. SELECT permissions on performance_schema (contains performance metrics)
GRANT SELECT ON performance_schema.* TO 'perf_monitor'@'%';

-- 3. PROCESS privilege (required for SHOW PROCESSLIST and process information)
GRANT PROCESS ON *.* TO 'perf_monitor'@'%';

-- 4. SHOW VIEW privilege (allows viewing database structure)
GRANT SHOW VIEW ON *.* TO 'perf_monitor'@'%';

-- 5. SELECT privilege on mysql.* for system table access (optional but recommended)
GRANT SELECT ON mysql.* TO 'perf_monitor'@'%';

-- 6. SHOW DATABASES privilege (allows listing databases)
GRANT SHOW DATABASES ON *.* TO 'perf_monitor'@'%';

-- 7. REPLICATION CLIENT privilege (allows SHOW MASTER/SLAVE STATUS - optional)
GRANT REPLICATION CLIENT ON *.* TO 'perf_monitor'@'%';

-- =============================================================================
-- FLUSH PRIVILEGES TO APPLY CHANGES
-- =============================================================================
FLUSH PRIVILEGES;

-- =============================================================================
-- VERIFY USER CREATION AND PERMISSIONS
-- =============================================================================

-- Show created user
SELECT User, Host FROM mysql.user WHERE User = 'perf_monitor';

-- Show granted privileges
SHOW GRANTS FOR 'perf_monitor'@'%';