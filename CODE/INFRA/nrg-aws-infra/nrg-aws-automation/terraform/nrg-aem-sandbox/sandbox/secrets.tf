/*
####################
# Create Secret for NRG Non-Prod AEM License
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_non_prod_license_secret" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-aem-non-prod-license"
  description             = "NRG AEM Non-Prod License"
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_non_prod_license_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-aem-non-prod-license"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-aem-non-prod-license"
    }
  )
}

####################
# Create Secret value to be encrypted.
#
# Note:
#       This is used to setup the NRG AEM Publisher servers. The license key will be managed
#       manually outside of Terraform by NRG Dev/Ops team
####################
resource "aws_secretsmanager_secret_version" "nrg_sandbox_aem_non_prod_license_secret_version" {
  secret_id     = aws_secretsmanager_secret.nrg_sandbox_aem_non_prod_license_secret.id
  secret_string = "replace-with-AEM-license-in-AWS-Console"
}

####################
# Get reference to the secret for NRG AEM Publisher license key
####################
data "aws_secretsmanager_secret_version" "nrg_sandbox_aem_non_prod_license_secret_version" {
  secret_id = aws_secretsmanager_secret.nrg_sandbox_aem_non_prod_license_secret.id

  depends_on = [
    aws_secretsmanager_secret_version.nrg_sandbox_aem_non_prod_license_secret_version
  ]
}

####################
# Get reference to the secret for NRG ADO Digital IT ADO PAT Token from NRG-Shared-Network account
####################
data "aws_secretsmanager_secret_version" "nrg_digital_it_ado_pat_token_secret_version" {
  secret_id = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_digital_it_ado_pat_token_secret_arn
}

####################
# Get reference to the secret for NRG AD LDAP Service Account from NRG-Shared-Network account
####################
data "aws_secretsmanager_secret_version" "aws_ad_ldap_svc_acct_secret_version" {
  secret_id = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_ad_ldap_service_account_secret_arn
}

####################
# Get reference to the secret for NRG Active Directory RootCA cert from NRG-Shared-Network account
####################
data "aws_secretsmanager_secret_version" "nrg_ad_root_ca_secret" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_ad_root_ca_cert
}

####################
# Get reference to the secrets for external SSL certs from NRG-Shared-Network account
####################
####################
# Reliant WWW SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_sandbox_aem_premium_reliant_www_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_sandbox_aem_premium_reliant_www_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_sandbox_aem_premium_reliant_www_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_sandbox_aem_premium_reliant_www_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_sandbox_aem_premium_reliant_www_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_sandbox_aem_premium_reliant_www_ssl_cert_private_key
}

####################
# Reliant Content SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_sandbox_aem_premium_reliant_content_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_sandbox_aem_premium_reliant_content_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_sandbox_aem_premium_reliant_content_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_sandbox_aem_premium_reliant_content_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_sandbox_aem_premium_reliant_content_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_sandbox_aem_premium_reliant_content_ssl_cert_private_key
}
/*
####################
# Create KMS Key (formerly CMK)
#
#  *** THIS IS ONLY NEEDED IN DEV. ALL OTHER ENVIRONMENTS THIS SHOULD NOT BE PRESET ***
#
####################
resource "aws_kms_key" "nrg_sandbox_aem_kms_key" {
  description              = "NRG Dev AEM Key used for Encrypting and sharing AMIs across accounts"
  key_usage                = local.nrg_sandbox_aem_kms.key_usage
  customer_master_key_spec = local.nrg_sandbox_aem_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_sandbox_aem_kms_main_policy.json
  deletion_window_in_days  = local.nrg_sandbox_aem_kms.deletion_window_in_days
  is_enabled               = local.nrg_sandbox_aem_kms.is_enabled
  enable_key_rotation      = local.nrg_sandbox_aem_kms.enable_key_rotation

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
resource "aws_kms_alias" "nrg_sandbox_aem_kms_alias" {
  name          = "alias/${local.common_name_prefix}-kms"
  target_key_id = aws_kms_key.nrg_sandbox_aem_kms_key.key_id
}
*/