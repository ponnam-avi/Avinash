####################
# Create Secret for Sitecore Main RDS Master DB User
####################
resource "aws_secretsmanager_secret" "sitecore_db_creds_secret" {
  name_prefix             = "${local.company}-${local.brand}-${local.project}-${local.environment}-db-creds-"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-sitecore-db-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-sitecore-db-secret"
    }
  )
}

####################
# Create Secret Version for Sitecore Main RDS Master DB User
####################
resource "aws_secretsmanager_secret_version" "sitecore_db_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.sitecore_db_creds_secret.id
  secret_string = jsonencode(local.rds_sitecore_master_db_credentials)
}

####################
# Create Random Password for Sitecore Main RDS Master DB User
####################
resource "random_password" "sitecore_db_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

####################
# Create Secret for Sitecore App DB User
####################
resource "aws_secretsmanager_secret" "sitecore_app_creds_secret" {
  name_prefix             = "${local.company}-${local.brand}-${local.project}-${local.environment}-app-creds-"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-sitecore-app-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-sitecore-app-secret"
    }
  )
}

####################
# Create Secret Version for Sitecore App DB User
####################
resource "aws_secretsmanager_secret_version" "sitecore_app_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.sitecore_app_creds_secret.id
  secret_string = jsonencode(local.rds_sitecore_master_db_credentials)
}

####################
# Create Random Password for Sitecore App DB User
####################
resource "random_password" "sitecore_app_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

####################
# Create Secret for Sitecore WWW RDS Master DB User
####################
resource "aws_secretsmanager_secret" "www_db_creds_secret" {
  name_prefix             = "${local.company}-${local.brand}-${local.project}-${local.environment}-www-db-creds-"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-www-db-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-www-db-secret"
    }
  )
}

####################
# Create Secret Version for Sitecore WWW RDS Master DB User
####################
resource "aws_secretsmanager_secret_version" "www_db_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.www_db_creds_secret.id
  secret_string = jsonencode(local.rds_www_master_db_credentials)
}

####################
# Create Random Password for Sitecore WWW RDS Master DB User
####################
resource "random_password" "www_db_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

####################
# Create Secret for Sitecore WWW RDS App DB User
####################
resource "aws_secretsmanager_secret" "www_app_creds_secret" {
  name_prefix             = "${local.company}-${local.brand}-${local.project}-${local.environment}-www-app-creds-"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-www-app-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-www-app-secret"
    }
  )
}

####################
# Create Secret Version for Sitecore WWW RDS App DB User
####################
resource "aws_secretsmanager_secret_version" "www_app_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.www_app_creds_secret.id
  secret_string = jsonencode(local.rds_www_master_db_credentials)
}

####################
# Create Random Password for Sitecore WWW RDS App DB User
####################
resource "random_password" "www_app_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

####################
# Create KMS Key (formerly CMK)
#
#  *** THIS IS ONLY NEEDED IN DEV. ALL OTHER ENVIRONMENTS THIS SHOULD NOT BE PRESET ***
#
####################
resource "aws_kms_key" "nrg_dev_sitecore_kms_key" {
  description              = "NRG Dev Sitecore Key used for Encrypting and sharing Sitecore AMIs across accounts"
  key_usage                = local.nrg_dev_sitecore_kms.key_usage
  customer_master_key_spec = local.nrg_dev_sitecore_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_dev_sitecore_kms_main_policy.json
  deletion_window_in_days  = local.nrg_dev_sitecore_kms.deletion_window_in_days
  is_enabled               = local.nrg_dev_sitecore_kms.is_enabled
  enable_key_rotation      = local.nrg_dev_sitecore_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-kms"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kms"
    }
  )
}

####################
# Create KMS Key Alias
#
#  *** THIS IS ONLY NEEDED IN DEV. ALL OTHER ENVIRONMENTS THIS SHOULD NOT BE PRESET ***
#
####################
resource "aws_kms_alias" "nrg_dev_sitecore_kms_alias" {
  name          = "alias/${local.common_name_prefix}-kms"
  target_key_id = aws_kms_key.nrg_dev_sitecore_kms_key.key_id
}

####################
# Get reference to NRG AWS AD Service Account credentials for Domain Joining and creating Shared Filesystem FSx
####################
data "aws_secretsmanager_secret" "nrg_aws_ad_svc_acct" {
  arn = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_ad_service_account_secret_arn
}

data "aws_secretsmanager_secret_version" "nrg_aws_ad_svc_acct" {
  secret_id = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_ad_service_account_secret_arn
}

####################
# Get reference to the secrets for external SSL certs from NRG-Shared-Network account
####################
####################
# Sitecore Cloudfront Distribution SAN Cert for Dev FQDNs
####################
data "aws_secretsmanager_secret_version" "nrg_dev_sitecore_cloudfront_san_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_dev_sitecore_cloudfront_san_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_dev_sitecore_cloudfront_san_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_dev_sitecore_cloudfront_san_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_dev_sitecore_cloudfront_san_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_dev_sitecore_cloudfront_san_ssl_cert_private_key
}

####################
# dev-mod.nrgenergy.com
####################
data "aws_secretsmanager_secret_version" "nrg_dev_sitecore_mod_nrgenergy_com_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_dev_sitecore_mod_nrgenergy_com_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_dev_sitecore_mod_nrgenergy_com_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_dev_sitecore_mod_nrgenergy_com_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_dev_sitecore_mod_nrgenergy_com_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_dev_sitecore_mod_nrgenergy_com_ssl_cert_private_key
}

####################
# dev-brandguide.nrg.com
####################
data "aws_secretsmanager_secret_version" "nrg_dev_sitecore_brandguide_nrg_com_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_dev_sitecore_brandguide_nrg_com_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_dev_sitecore_brandguide_nrg_com_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_dev_sitecore_brandguide_nrg_com_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_dev_sitecore_brandguide_nrg_com_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_dev_sitecore_brandguide_nrg_com_ssl_cert_private_key
}

####################
# dev-brand.greenmountain.com
####################
data "aws_secretsmanager_secret_version" "nrg_dev_sitecore_brand_greenmountain_com_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_dev_sitecore_brand_greenmountain_com_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_dev_sitecore_brand_greenmountain_com_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_dev_sitecore_brand_greenmountain_com_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_dev_sitecore_brand_greenmountain_com_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_dev_sitecore_brand_greenmountain_com_ssl_cert_private_key
}
