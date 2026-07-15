####################
# Secrets & KMS Key to share w/ EE Prod
####################

####################
# Create Secret for EE Prod - ComparePlans to store external SSL certificate body
####################
resource "aws_secretsmanager_secret" "ee_prod_compareplans_api_everythingenergy_com_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-${local.environment}-ee-prod-compareplans-api-everythingenergy-com-cert-body"
  description             = "EE Prod Compare Plans SSL Certificate Body for api.everythingenergy.com"
  kms_key_id              = aws_kms_key.ee_prod_compareplans_kms_key.arn
  policy                  = data.aws_iam_policy_document.ee_prod_compareplans_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-ee-prod-compareplans-api-everythingenergy-com-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ee-prod-compareplans-api-everythingenergy-com-cert-body"
    }
  )
}

####################
# Create Secret for EE Prod - ComparePlans to store external SSL certificate chain
####################
resource "aws_secretsmanager_secret" "ee_prod_compareplans_api_everythingenergy_com_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-${local.environment}-ee-prod-compareplans-api-everythingenergy-com-cert-chain"
  description             = "EE Prod Compare Plans SSL Certificate Chain for api.everythingenergy.com"
  kms_key_id              = aws_kms_key.ee_prod_compareplans_kms_key.arn
  policy                  = data.aws_iam_policy_document.ee_prod_compareplans_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-ee-prod-compareplans-api-everythingenergy-com-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ee-prod-compareplans-api-everythingenergy-com-cert-chain"
    }
  )
}

####################
# Create Secret for EE Prod - ComparePlans to store external SSL certificate private key
####################
resource "aws_secretsmanager_secret" "ee_prod_compareplans_api_everythingenergy_com_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-${local.environment}-ee-prod-compareplans-api-everythingenergy-com-cert-private-key"
  description             = "EE Prod Compare Plans SSL Certificate Private Key for api.everythingenergy.com"
  kms_key_id              = aws_kms_key.ee_prod_compareplans_kms_key.arn
  policy                  = data.aws_iam_policy_document.ee_prod_compareplans_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-ee-prod-compareplans-api-everythingenergy-com-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ee-prod-compareplans-api-everythingenergy-com-cert-private-key"
    }
  )
}

####################
# Create KMS Key (formerly CMK) for EE Prod - ComparePlans
####################
resource "aws_kms_key" "ee_prod_compareplans_kms_key" {
  description              = "KMS Key for encrypting SSL Cert and sharing with EE Prod ComparePlans"
  key_usage                = local.nrg_default_kms.key_usage
  customer_master_key_spec = local.nrg_default_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.ee_prod_compareplans_kms_main_policy.json
  deletion_window_in_days  = local.nrg_default_kms.deletion_window_in_days
  is_enabled               = local.nrg_default_kms.is_enabled
  enable_key_rotation      = local.nrg_default_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-kms-ee-prod-compareplans"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kms-ee-prod-compareplans"
    }
  )
}

####################
# Create KMS Key Alias
####################
resource "aws_kms_alias" "ee_prod_compare_plans_kms_alias" {
  name          = "alias/${local.common_name_prefix}-kms-ee-prod-compareplans"
  target_key_id = aws_kms_key.ee_prod_compareplans_kms_key.key_id
}
