####################
# Secrets & KMS Key to share w/ NRG Dev account for Sitecore Project
####################

####################
# Create Secret for NRG Dev - Sitecore to store external SSL certificate body for Cloudfront Distribution SAN Cert
####################
resource "aws_secretsmanager_secret" "nrg_dev_sitecore_cloudfront_san_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-sitecore-cloudfront-san-cert-body"
  description             = "NRG Dev Sitecore SSL Certificate Body for Cloudfront Distribution SAN Cert"
  kms_key_id              = aws_kms_key.nrg_dev_sitecore_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_sitecore_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-sitecore-cloudfront-san-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-sitecore-cloudfront-san-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - Sitecore to store external SSL certificate chain for Cloudfront Distribution SAN Cert
####################
resource "aws_secretsmanager_secret" "nrg_dev_sitecore_cloudfront_san_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-sitecore-cloudfront-san-cert-chain"
  description             = "NRG Dev Sitecore SSL Certificate Chain for Cloudfront Distribution SAN Cert"
  kms_key_id              = aws_kms_key.nrg_dev_sitecore_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_sitecore_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-sitecore-cloudfront-san-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-sitecore-cloudfront-san-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - Sitecore to store external SSL private key body for Cloudfront Distribution SAN Cert
####################
resource "aws_secretsmanager_secret" "nrg_dev_sitecore_cloudfront_san_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-sitecore-cloudfront-san-cert-private-key"
  description             = "NRG Dev Sitecore SSL Certificate Private Key for Cloudfront Distribution SAN Cert"
  kms_key_id              = aws_kms_key.nrg_dev_sitecore_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_sitecore_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-sitecore-cloudfront-san-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-sitecore-cloudfront-san-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - Sitecore to store external SSL certificate body for dev-brand.greenmountain.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_sitecore_brand_greenmountain_com_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-sitecore-brand-greenmountain-com-cert-body"
  description             = "NRG Dev Sitecore SSL Certificate Body for dev-brand.greenmountain.com"
  kms_key_id              = aws_kms_key.nrg_dev_sitecore_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_sitecore_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-sitecore-brand-greenmountain-com-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-sitecore-brand-greenmountain-com-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - Sitecore to store external SSL certificate chain for dev-brand.greenmountain.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_sitecore_brand_greenmountain_com_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-sitecore-brand-greenmountain-com-cert-chain"
  description             = "NRG Dev Sitecore SSL Certificate Chain for dev-brand.greenmountain.com"
  kms_key_id              = aws_kms_key.nrg_dev_sitecore_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_sitecore_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-sitecore-brand-greenmountain-com-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-sitecore-brand-greenmountain-com-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - Sitecore to store external SSL private key body for dev-brand.greenmountain.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_sitecore_brand_greenmountain_com_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-sitecore-brand-greenmountain-com-cert-private-key"
  description             = "NRG Dev Sitecore SSL Certificate Private Key for dev-brand.greenmountain.com"
  kms_key_id              = aws_kms_key.nrg_dev_sitecore_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_sitecore_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-sitecore-brand-greenmountain-com-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-sitecore-brand-greenmountain-com-cert-private-key"
    }
  )
}

####################
# Create KMS Key (formerly CMK) for NRG Dev - Sitecore
####################
resource "aws_kms_key" "nrg_dev_sitecore_kms_key" {
  description              = "KMS Key for encrypting SSL Certs and sharing with NRG Dev Sitecore"
  key_usage                = local.nrg_default_kms.key_usage
  customer_master_key_spec = local.nrg_default_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_dev_sitecore_kms_main_policy.json
  deletion_window_in_days  = local.nrg_default_kms.deletion_window_in_days
  is_enabled               = local.nrg_default_kms.is_enabled
  enable_key_rotation      = local.nrg_default_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-kms-nrg-dev-sitecore"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kms-nrg-dev-sitecore"
    }
  )
}

####################
# Create KMS Key Alias
####################
resource "aws_kms_alias" "nrg_dev_sitecore_kms_alias" {
  name          = "alias/${local.common_name_prefix}-kms-nrg-dev-sitecore"
  target_key_id = aws_kms_key.nrg_dev_sitecore_kms_key.key_id
}
