## About Secret Manager -> Secrets
Secrets must be used only if the value is really kind of Secrets like Passwords/Tokens.
- All the Secrets names should be prefixed with 'secret/kv'
- If the credentials for a Secret are managed by the Terraform then use 'tf' in the name just after the 'kv'.
    - Example:
        ```
        secrets/kv/tf/{BRAND}/{TYPE_OF_CREDENTIALS} - > secrets/kv/tf/oam/common-creds
        ```
- If the credentials for a Secret is managed by external users then use normal names.
    - Example:
        ```
        secrets/kv/{BRAND}/{TYPE_OF_CREDENTIALS} - > secrets/kv/oam/common-creds
        ```
### Some conventions while creating resource AWS Secret Manager (aws_secretsmanager_secret)
- If the Secret name is "secrets/kv/oam/common-creds" then
    - The name of the resource ‘aws_secretsmanager_secret’ should follow the same naming pattern starting with 'kv'.
        ```
        resource "aws_secretsmanager_secret" "kv_oam_common_creds" {
        }    
        ```
    - Tag name should also follow the same naming pattern (use dash)
        ```
        Name           = "${local.common_name_prefix}-${local.project}-kv-oam-common-creds"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kv-oam-common-creds"
        ```

        Example:

        ```
            resource "aws_secretsmanager_secret" "kv_oam_common_creds" {
            name                    = "secrets/kv/oam/common-creds"
            description             = "OAM Common Creds"
            recovery_window_in_days = 10

            tags = merge(
                local.common_tags,
                {
                Name           = "${local.common_name_prefix}-${local.project}-kv-oam-common-creds"
                OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kv-oam-common-creds"
                }
            )
            }
        ```

## About System Manager -> Parameter Store
Parameter Store must be used only if the values are not Secrets & can be used for keeping Password/Tokens temporary (must be deleted).
As of Today Parameter Store is not managed by Terraform.
- All the keys of Parameters should be prefixed with "/app/"
- Naming of keys
      Example:
      ```
      "/app/{BRAND}/..."
      ```
###  About Cognito
- There are two custom user pools in this project with identical properties.
- Both the user pools needs attachment to external cognito lambda triggers.
    - So during the initial run of the TF code if the external lambda does not exist (say when moving from dev to prelive or to prelive while the lambda code is not ready), please set this property in the locals.tf to `false`
    ```
        is_cognito_trigger_enabled = false
    ```
- There are also cognito user pool specific email templates with customized templates that are used by cognito for sending emails that are maintained by environment in the templates folder.