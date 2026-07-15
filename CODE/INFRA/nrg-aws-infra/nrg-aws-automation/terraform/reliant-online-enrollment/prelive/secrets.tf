resource "random_password" "db_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "app_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "oe_app_dba_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "irw_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "choice_db_password" {
  length      = 16
  special     = true
  min_lower   = 2
  min_upper   = 2
  min_numeric = 2
  min_special = 2

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "es_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

resource "aws_secretsmanager_secret" "oe_jwt_creds_secret" {
  name_prefix             = "${local.company}-${local.brand}-${local.project}-${local.environment}-jwt-secret-"
  description             = "OE JWT App Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-oe-jwt-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-jwt-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "oe_jwt_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.oe_jwt_creds_secret.id
  secret_string = random_password.jwt_password.result
}

resource "random_password" "jwt_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}


####################
# Create Common Secrets for various Application needs
####################
resource "aws_secretsmanager_secret" "app_common_creds" {
  name                    = "secrets/kv/app/common-creds"
  description             = "Common Secrets for various Application needs"  
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-common-creds"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-common-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "app_common_creds_version" {
  secret_id     = aws_secretsmanager_secret.app_common_creds.id
  secret_string = "replace-with-custom-header-details-in-AWS-Console"
}

####################
# prelive-api.reliant.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prelive_api_reliant_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.reliant-prelive[local.external_sites.api.domain_name]
}
data "aws_secretsmanager_secret_version" "nrg_prelive_api_reliant_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.reliant-prelive[local.external_sites.api.domain_name]
}
data "aws_secretsmanager_secret_version" "nrg_prelive_api_reliant_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.reliant-prelive[local.external_sites.api.domain_name]
}

####################
# prelive-signup.reliant.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prelive_signup_reliant_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.reliant-prelive[local.external_sites.signup.domain_name]
}
data "aws_secretsmanager_secret_version" "nrg_prelive_signup_reliant_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.reliant-prelive[local.external_sites.signup.domain_name]
}
data "aws_secretsmanager_secret_version" "nrg_prelive_signup_reliant_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.reliant-prelive[local.external_sites.signup.domain_name]
}