resource "aws_secretsmanager_secret" "data_marketplace_es_creds_secret" {
  name_prefix             = "${local.company}-${local.brand}-${local.project}-${local.environment}-es-creds-"
  description             = "Data Marketplace ElasticSearch Master User Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-${local.project}-es-secret"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-es-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "data_marketplace_es_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.data_marketplace_es_creds_secret.id
  secret_string = random_password.es_password.result
}

resource "random_password" "es_password" {
  length      = 16
  lower       = true
  min_lower   = 1
  min_upper   = 1
  min_numeric = 1
  min_special = 1
  number      = true
  special     = true
  upper       = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

resource "aws_secretsmanager_secret" "data_marketplace_collibra_creds_secret" {
  name_prefix             = "${local.company}-${local.brand}-${local.project}-${local.environment}-collibra-creds-"
  description             = "Data Marketplace Collibra User Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-${local.project}-collibra-secret"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-collibra-secret"
    }
  )
}

resource "aws_secretsmanager_secret" "data_marketplace_dmp_creds_secret" {
  name_prefix             = "${local.company}-${local.brand}-${local.project}-${local.environment}-dmp-service-account-creds-"
  description             = "Data Marketplace DMP Service Account Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-${local.project}-dmp-service-account-secret"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dmp-service-account-secret"
    }
  )
}


####################
# Get reference to the secrets for external SSL certs from NRG-Shared-Network account
####################
####################
# NRG Datalake DataMarketplace Cloudfront Distribution mktpl.nrg.com cert
####################
data "aws_secretsmanager_secret_version" "nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_private_key
}

####################
# api.mktpl.nrg.com
####################
data "aws_secretsmanager_secret_version" "nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_private_key
}