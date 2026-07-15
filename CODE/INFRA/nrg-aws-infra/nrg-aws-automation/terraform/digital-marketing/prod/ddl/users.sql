USE digital_marketing_db;

-- Create App user and grant permissions for application runtime (DML) "username: cep_user"
CREATE USER 'cep_user'@'%' identified BY '<REPLACE_WITH_CREDS_FROM_SECRETS_MANAGER>';
GRANT DELETE, INSERT, SELECT, UPDATE, EXECUTE ON cep.* TO 'cep_user'@'%';
Commit;
