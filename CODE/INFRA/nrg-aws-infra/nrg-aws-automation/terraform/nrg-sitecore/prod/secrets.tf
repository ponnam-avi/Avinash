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
# Get reference to NRG AWS AD Service Account credentials for Domain Joining and creating Shared Filesystem FSx
####################
data "aws_secretsmanager_secret_version" "nrg_aws_ad_svc_acct" {
  secret_id = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_ad_service_account_secret_arn
}


####################
# Get reference to the secrets for external SSL certs from NRG-Shared-Network account
####################
####################
# Sitecore Cloudfront Distribution SAN Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prod_sitecore_cloudfront_san_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_sitecore_cloudfront_san_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prod_sitecore_cloudfront_san_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_sitecore_cloudfront_san_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prod_sitecore_cloudfront_san_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_sitecore_cloudfront_san_ssl_cert_private_key
}

####################
# mod.nrgenergy.com
####################
data "aws_secretsmanager_secret_version" "nrg_prod_sitecore_mod_nrgenergy_com_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_sitecore_mod_nrgenergy_com_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prod_sitecore_mod_nrgenergy_com_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_sitecore_mod_nrgenergy_com_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prod_sitecore_mod_nrgenergy_com_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_sitecore_mod_nrgenergy_com_ssl_cert_private_key
}

####################
# brandguide.nrg.com
####################
data "aws_secretsmanager_secret_version" "nrg_prod_sitecore_brandguide_nrg_com_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_sitecore_brandguide_nrg_com_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prod_sitecore_brandguide_nrg_com_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_sitecore_brandguide_nrg_com_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prod_sitecore_brandguide_nrg_com_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_sitecore_brandguide_nrg_com_ssl_cert_private_key
}

####################
# brand.greenmountain.com
####################
data "aws_secretsmanager_secret_version" "nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_private_key
}
