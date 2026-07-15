####################
# Create Secret metadata for NRG AD AWS Service Account
####################
resource "aws_secretsmanager_secret" "aws_ad_svc_acct_secret" {
  name                    = "${local.company}-${local.brand}-${local.project}-${local.environment}-aws-ad-svc-acct"
  description             = "NRG Wintel AD Service Account for AWS Domain Joining"
  kms_key_id              = aws_kms_key.nrg_wintel_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_shared_wintel_shared_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-aws-ad-svc-acct"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-aws-ad-svc-acct"
    }
  )
}

####################
# Create Secret value to be encrypted. 
#
# Note: 
#       This is used initially to setup the NRG AD AWS Service Account username/password. The password will be managed 
#       manually outside of Terraform
####################
resource "aws_secretsmanager_secret_version" "aws_ad_svc_acct_secret_version" {
  secret_id     = aws_secretsmanager_secret.aws_ad_svc_acct_secret.id
  secret_string = jsonencode(local.aws_ad_service_account_credentials)
}

####################
# Create Secret metadata for NRG AD FSx Service Account used to mount FSx volumes
####################
resource "aws_secretsmanager_secret" "aws_ad_fsx_svc_acct_secret" {
  name                    = "${local.company}-${local.brand}-${local.project}-${local.environment}-fsx-ad-svc-acct"
  description             = "NRG Wintel AD FSx Service Account for AWS FSx Mounting"
  kms_key_id              = aws_kms_key.nrg_wintel_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_shared_wintel_shared_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-aws-fsx-svc-acct"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-aws-fsx-svc-acct"
    }
  )
}

####################
# Create Secret value to be encrypted. 
#
# Note: 
#       This is used initially to setup the NRG AD AWS Service Account username/password. The password will be managed 
#       manually outside of Terraform
####################
resource "aws_secretsmanager_secret_version" "aws_ad_fsx_svc_acct_secret_version" {
  secret_id     = aws_secretsmanager_secret.aws_ad_fsx_svc_acct_secret.id
  secret_string = jsonencode(local.aws_ad_fsx_service_account_credentials)
}

####################
# Create Secret metadata for Digital IT ADO Build Agent PAT Token
####################
resource "aws_secretsmanager_secret" "digital_it_ado_pat_token_secret" {
  name                    = "${local.company}-${local.brand}-${local.project}-${local.environment}-digital-it-ado-pat-token"
  description             = "NRG Digital IT ADO PAT Token for Build Agents"
  kms_key_id              = aws_kms_key.nrg_wintel_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_shared_wintel_ado_pat_token_shared_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-digital-it-ado-pat-token"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-digital-it-ado-pat-token"
    }
  )
}

####################
# Create Secret value to be encrypted. 
#
# Note: 
#       This is used initially to setup the NRG ADO Digital IT PAT Token. The PAT Token will be managed 
#       manually outside of Terraform by DevOps team
####################
resource "aws_secretsmanager_secret_version" "digital_it_ado_pat_token_secret_version" {
  secret_id     = aws_secretsmanager_secret.digital_it_ado_pat_token_secret.id
  secret_string = "replace-with-PAT-Token-in-AWS-Console"
}

####################
# Create Secret metadata for SSSD Obfuscated password for Bind User (AD LDAP Service Account) used for Linux integration w/ AD
####################
resource "aws_secretsmanager_secret" "aws_ad_ldap_svc_acct_secret" {
  name                    = "${local.company}-${local.brand}-${local.project}-${local.environment}-ad-ldap-svc-acct"
  description             = "NRG AD LDAP Service Account for SSSD AD LDAP Searches"
  kms_key_id              = aws_kms_key.nrg_wintel_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_shared_wintel_ad_ldap_svc_accout_shared_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-ad-ldap-svc-acct"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ad-ldap-svc-acct"
    }
  )
}

####################
# Create Secret value to be encrypted. 
#
# Note: 
#       This is used initially to setup the NRG AD AWS Service Account username/password for LDAP seraches against AD for SSSD to enable single sign-on.
#       The password will be managed manually outside of Terraform
####################
resource "aws_secretsmanager_secret_version" "aws_ad_ldap_svc_acct_secret_version" {
  secret_id     = aws_secretsmanager_secret.aws_ad_ldap_svc_acct_secret.id
  secret_string = jsonencode(local.aws_ad_ldap_service_account_credentials)
}

####################
# Create KMS Key (formerly CMK)
####################
resource "aws_kms_key" "nrg_wintel_kms_key" {
  description              = "NRG Key used for Encrypting and sharing across accounts"
  key_usage                = local.nrg_wintel_kms.key_usage
  customer_master_key_spec = local.nrg_wintel_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_shared_wintel_kms_main_policy.json
  deletion_window_in_days  = local.nrg_wintel_kms.deletion_window_in_days
  is_enabled               = local.nrg_wintel_kms.is_enabled
  enable_key_rotation      = local.nrg_wintel_kms.enable_key_rotation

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
####################
resource "aws_kms_alias" "nrg_wintel_kms_alias" {
  name          = "alias/${local.company}-shared-${local.project}-cmk"
  target_key_id = aws_kms_key.nrg_wintel_kms_key.key_id
}

####################
# Retreiving Secret from AWS since password was set via console and not through Terraform
####################
data "aws_secretsmanager_secret_version" "aws_ad_svc_acct_secret_version" {
  secret_id = aws_secretsmanager_secret.aws_ad_svc_acct_secret.id
}
