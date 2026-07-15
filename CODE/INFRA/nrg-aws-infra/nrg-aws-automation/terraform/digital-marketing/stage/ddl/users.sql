USE digital_marketing_db;

-- Create APP DBA user and grant permissions for managing DDL "username: cep_app"
CREATE USER 'cep_app'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER';
GRANT CREATE, ALTER, DELETE, INSERT, SELECT, UPDATE, CREATE ROUTINE, ALTER ROUTINE, EXECUTE ON cep_stg.* TO 'cep_app'@'%';

-- Create App user and grant permissions for application runtime (DML) "username: cep_user"
CREATE USER 'cep_user'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER>';
GRANT DELETE, INSERT, SELECT, UPDATE, EXECUTE ON cep_stg.* TO 'cep_user'@'%';

-- Create App user and grant permissions for application runtime (DML) "username: tcg_user"
CREATE USER 'tcg_user'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER>';
GRANT DELETE, INSERT, SELECT, UPDATE, EXECUTE ON cep_stg.* TO 'tcg_user'@'%';