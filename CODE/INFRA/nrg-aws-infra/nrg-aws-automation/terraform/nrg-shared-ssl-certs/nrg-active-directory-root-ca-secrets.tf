####################
# Secrets & KMS Key to share w/ NRG Prod account for Sitecore Project
####################

####################
# Create Secret for NRG Active Directory RootCA used for Linux Single Sign-on
####################
resource "aws_secretsmanager_secret" "nrg_ad_root_ca_secret" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-active-directory-root-ca-cert"
  description             = "NRG Active Directory RootCA Certificate"
  kms_key_id              = aws_kms_key.nrg_ad_root_ca_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_ad_root_ca_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-active-directory-root-ca-cert"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-active-directory-root-ca-cert"
    }
  )
}

####################
# Create KMS Key (formerly CMK) for NRG Active Directory RootCA
####################
resource "aws_kms_key" "nrg_ad_root_ca_kms_key" {
  description              = "KMS Key for encrypting NRG Active Directory RootCA and sharing with other accounts"
  key_usage                = local.nrg_default_kms.key_usage
  customer_master_key_spec = local.nrg_default_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_ad_root_ca_kms_main_policy.json
  deletion_window_in_days  = local.nrg_default_kms.deletion_window_in_days
  is_enabled               = local.nrg_default_kms.is_enabled
  enable_key_rotation      = local.nrg_default_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-kms-nrg-active-directory-root-ca"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kms-nrg-active-directory-root-ca"
    }
  )
}

####################
# Create KMS Key Alias
####################
resource "aws_kms_alias" "nrg_ad_root_ca_kms_alias" {
  name          = "alias/${local.common_name_prefix}-kms-nrg-active-directory-root-ca"
  target_key_id = aws_kms_key.nrg_ad_root_ca_kms_key.key_id
}
