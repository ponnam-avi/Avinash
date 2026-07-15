####################
# Create Secret for AWS Datasync Source urls and credentials
####################
resource "aws_secretsmanager_secret" "aws_datasync_source_secrets" {
  name                    = "secrets/kv/aws-datasync/nrg-aws-datasync-source-secrets"
  description             = "Secrets for various AWS Datasync sources"
  policy                  = data.aws_iam_policy_document.nrg_pci_aws_datasync_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-aws-datasync-source-secrets"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-aws-datasync-source-secrets"
    }
  )
}

resource "aws_secretsmanager_secret_version" "aws_datasync_source_secrets_version" {
  secret_id     = aws_secretsmanager_secret.aws_datasync_source_secrets.id
  secret_string = "replace-with-custom-header-details-in-AWS-Console"
}

data "aws_secretsmanager_secret_version" "aws_datasync_source_secrets_version" {
  secret_id = aws_secretsmanager_secret.aws_datasync_source_secrets.id
}

####################
# Create Admin Secret whose values will be managed by Terraform
####################
resource "aws_secretsmanager_secret" "call_retrieval_admin_secret" {
  name                    = "secrets/kv/call-recordings/admin"
  description             = "NRG Call Retrieval Admin Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-${local.app_display_name}-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "admin_secrets" {
  secret_id     = aws_secretsmanager_secret.call_retrieval_admin_secret.id
  secret_string = jsonencode(local.call_retrieval_admin_secrets)
}

data "aws_secretsmanager_secret_version" "admin_secrets_version" {
  secret_id = aws_secretsmanager_secret.call_retrieval_admin_secret.id
}


####################
# Create Call Retrieval App DB Secret
# The values will be managed by Terraform and arn will be used in aws_db_proxy in datatier.tf
####################
resource "aws_secretsmanager_secret" "call_retrieval_rds_cluster_app_db_secret_tf" {
  name                    = "secrets/kv/app/call-retrieval/app-db-user-tf"
  description             = "NRG Call Retrieval App DB Secret for Terraform managed key/values"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-${local.app_display_name}-app-db-tf-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}-app-db-tf-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "call_retrieval_rds_cluster_app_db_secret_tf" {
  secret_id     = aws_secretsmanager_secret.call_retrieval_rds_cluster_app_db_secret_tf.id
  secret_string = jsonencode(local.call_retrieval_app_db_credentials)
}

####################
# Random password generation
####################
resource "random_password" "master_db_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "call_retrieval_app_dba_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "call_retrieval_app_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "aws_secretsmanager_secret" "app_jwt_creds" {
  name                    = "secrets/kv/app/call-retrieval/${local.company}-${local.brand}-${local.project}-app-jwt-creds"
  description             = "App JWT User Creds"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-app-jwt-creds"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-app-jwt-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "app_jwt_creds_version" {
  secret_id     = aws_secretsmanager_secret.app_jwt_creds.id
  secret_string = random_password.app_jwt_password.result
}

resource "random_password" "app_jwt_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

