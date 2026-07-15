####################
# Secrets & KMS Key to share w/ NRG Datalake Prod account for DataMarketplace Project
####################

####################
# Create Secret for NRG Datalake Prod - DataMarketplace to store external SSL certificate body for mktpl.nrg.com cert
####################
resource "aws_secretsmanager_secret" "nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-datalake-prod-data-marketplace-mktpl-nrg-com-cert-body"
  description             = "NRG Datalake Prod DataMarketplace SSL Certificate Body for mktpl.nrg.com Cert"
  kms_key_id              = aws_kms_key.nrg_datalake_prod_data_marketplace_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_datalake_prod_data_marketplace_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-datalake-prod-data-marketplace-mktpl-nrg-com-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-datalake-prod-data-marketplace-mktpl-nrg-com-cert-body"
    }
  )
}

####################
# Create Secret for NRG Datalake Prod - DataMarketplace to store external SSL certificate chain for mktpl.nrg.com cert 
####################
resource "aws_secretsmanager_secret" "nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-datalake-prod-data-marketplace-mktpl-nrg-com-cert-chain"
  description             = "NRG Datalake Prod DataMarketplace SSL Certificate Chain for mktpl.nrg.com Cert"
  kms_key_id              = aws_kms_key.nrg_datalake_prod_data_marketplace_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_datalake_prod_data_marketplace_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-datalake-prod-data-marketplace-mktpl-nrg-com-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-datalake-prod-data-marketplace-mktpl-nrg-com-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Datalake Prod - DataMarketplace to store external SSL private key body for mktpl.nrg.com cert
####################                                      
resource "aws_secretsmanager_secret" "nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-datalake-prod-data-marketplace-mktpl-nrg-com-cert-private-key"
  description             = "NRG Datalake Prod DataMarketplace SSL Certificate Private Key for mktpl.nrg.com Cert"
  kms_key_id              = aws_kms_key.nrg_datalake_prod_data_marketplace_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_datalake_prod_data_marketplace_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-datalake-prod-data-marketplace-mktpl-nrg-com-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-datalake-prod-data-marketplace-mktpl-nrg-com-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Datalake Prod - DataMarketplace to store external SSL certificate body for api.mktpl.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-datalake-prod-data-marketplace-api-mktpl-nrg-com-cert-body"
  description             = "NRG Datalake Prod DataMarketplace SSL Certificate Body for api.mktpl.nrg.com"
  kms_key_id              = aws_kms_key.nrg_datalake_prod_data_marketplace_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_datalake_prod_data_marketplace_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-datalake-prod-data-marketplace-api-mktpl-nrg-com-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-datalake-prod-data-marketplace-api-mktpl-nrg-com-cert-body"
    }
  )
}

####################
# Create Secret for NRG Datalake Prod - DataMarketplace to store external SSL certificate chain for api.mktpl.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-datalake-prod-data-marketplace-api-mktpl-nrg-com-cert-chain"
  description             = "NRG Datalake Prod DataMarketplace SSL Certificate Chain for api.mktpl.nrg.com"
  kms_key_id              = aws_kms_key.nrg_datalake_prod_data_marketplace_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_datalake_prod_data_marketplace_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-datalake-prod-data-marketplace-api-mktpl-nrg-com-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-datalake-prod-data-marketplace-api-mktpl-nrg-com-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Datalake Prod - DataMarketplace to store external SSL private key body for api.mktpl.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-datalake-prod-data-marketplace-api-mktpl-nrg-com-cert-private-key"
  description             = "NRG Datalake Prod DataMarketplace SSL Certificate Private Key for api.mktpl.nrg.com"
  kms_key_id              = aws_kms_key.nrg_datalake_prod_data_marketplace_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_datalake_prod_data_marketplace_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-datalake-prod-data-marketplace-api-mktpl-nrg-com-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-datalake-prod-data-marketplace-api-mktpl-nrg-com-cert-private-key"
    }
  )
}


####################
# Create KMS Key (formerly CMK) for NRG Datalake Prod - DataMarketplace
####################
resource "aws_kms_key" "nrg_datalake_prod_data_marketplace_kms_key" {
  description              = "KMS Key for encrypting SSL Certs and sharing with NRG Datalake Prod DataMarketplace"
  key_usage                = local.nrg_default_kms.key_usage
  customer_master_key_spec = local.nrg_default_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_datalake_prod_data_marketplace_kms_main_policy.json
  deletion_window_in_days  = local.nrg_default_kms.deletion_window_in_days
  is_enabled               = local.nrg_default_kms.is_enabled
  enable_key_rotation      = local.nrg_default_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-kms-nrg-datalake-prod-data-marketplace"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kms-nrg-datalake-prod-data-marketplace"
    }
  )
}

####################
# Create KMS Key Alias
####################
resource "aws_kms_alias" "nrg_datalake_prod_data_marketplace_kms_alias" {
  name          = "alias/${local.common_name_prefix}-kms-nrg-datalake-prod-data-marketplace"
  target_key_id = aws_kms_key.nrg_datalake_prod_data_marketplace_kms_key.key_id
}
