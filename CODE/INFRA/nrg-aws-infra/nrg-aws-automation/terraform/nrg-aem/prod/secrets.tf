####################
# Create Secret for NRG Non-Prod AEM License
####################
resource "aws_secretsmanager_secret" "nrg_prod_aem_non_prod_license_secret" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-aem-non-prod-license"
  description             = "NRG AEM Non-Prod License"
  policy                  = data.aws_iam_policy_document.nrg_prod_aem_license_secret_policy.json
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
resource "aws_secretsmanager_secret_version" "nrg_prod_aem_non_prod_license_secret_version" {
  secret_id     = aws_secretsmanager_secret.nrg_prod_aem_non_prod_license_secret.id
  secret_string = "replace-with-AEM-license-in-AWS-Console"
}

####################
# Get reference to the secret for NRG AEM Publisher license key
####################
data "aws_secretsmanager_secret_version" "nrg_prod_aem_non_prod_license_secret_version" {
  secret_id = aws_secretsmanager_secret.nrg_prod_aem_non_prod_license_secret.id

  depends_on = [
    aws_secretsmanager_secret_version.nrg_prod_aem_non_prod_license_secret_version
  ]
}

####################
# Create Secret for NRG Non-Prod AEM License
####################
resource "aws_secretsmanager_secret" "nrg_prod_aem_prod_license_secret" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-aem-prod-license"
  description             = "NRG AEM Prod License"
  policy                  = data.aws_iam_policy_document.nrg_prod_aem_license_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-aem-prod-license"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-aem-prod-license"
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
resource "aws_secretsmanager_secret_version" "nrg_prod_aem_prod_license_secret_version" {
  secret_id     = aws_secretsmanager_secret.nrg_prod_aem_prod_license_secret.id
  secret_string = "replace-with-AEM-license-in-AWS-Console"
}

####################
# Get reference to the secret for NRG AEM Publisher license key
####################
data "aws_secretsmanager_secret_version" "nrg_prod_aem_prod_license_secret_version" {
  secret_id = aws_secretsmanager_secret.nrg_prod_aem_prod_license_secret.id

  depends_on = [
    aws_secretsmanager_secret_version.nrg_prod_aem_prod_license_secret_version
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
# Reliant WWW SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_reliant_www_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_reliant_www_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_reliant_www_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_reliant_www_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_reliant_www_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_reliant_www_ssl_cert_private_key
}

####################
# Reliant Content SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_reliant_content_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_reliant_content_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_reliant_content_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_reliant_content_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_reliant_content_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_reliant_content_ssl_cert_private_key
}


####################
# Reliant prelive-WWW SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_reliant_www_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_reliant_www_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_reliant_www_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_reliant_www_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_reliant_www_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_reliant_www_ssl_cert_private_key
}

####################
# Reliant prelive-Content SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_reliant_content_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_reliant_content_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_reliant_content_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_reliant_content_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_reliant_content_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_reliant_content_ssl_cert_private_key
}

####################
# DE Canada WWW SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_canada_www_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_canada_www_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_canada_www_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_canada_www_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_canada_www_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_canada_www_ssl_cert_private_key
}

####################
# DE Canada Content SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_canada_content_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_canada_content_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_canada_content_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_canada_content_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_canada_content_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_canada_content_ssl_cert_private_key
}

####################
# DE Canada prelive WWW SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_canada_www_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_canada_www_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_canada_www_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_canada_www_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_canada_www_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_canada_www_ssl_cert_private_key
}

####################
# DE Canada  prelive Content SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_canada_content_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_canada_content_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_canada_content_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_canada_content_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_canada_content_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_canada_content_ssl_cert_private_key
}

####################
# DE WWW SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_www_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_www_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_www_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_www_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_www_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_www_ssl_cert_private_key
}

####################
# DE Content SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_content_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_content_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_content_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_content_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_content_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_content_ssl_cert_private_key
}

####################
# DE prelive WWW SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_www_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_www_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_www_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_www_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_www_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_www_ssl_cert_private_key
}

####################
# DE prelive Content SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_content_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_content_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_content_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_content_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_content_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_content_ssl_cert_private_key
}

####################
# CSI Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_csi_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_csi_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_csi_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_csi_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_csi_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_csi_ssl_cert_private_key
}

####################
# NRG Assets prelive SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_nrgassets_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_nrgassets_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_nrgassets_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_nrgassets_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_nrgassets_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_nrgassets_ssl_cert_private_key
}

####################
# www nrg SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_nrg_www_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_nrg_www_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_nrg_www_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_nrg_www_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_nrg_www_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_nrg_www_ssl_cert_private_key
}

####################
# Create Secret for NRG AEM ALB custom header
####################
resource "aws_secretsmanager_secret" "aem_pb_custom_header_secret" {
  name                    = "secrets/kv/aem/nrg-aem-pb-custom-header-secret"
  description             = "NRG AEM pb prod custom header"
  policy                  = data.aws_iam_policy_document.aem_pb_custom_header_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-custom-header-secret"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-custom-header-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "aem_pb_custom_header_secret_version" {
  secret_id     = aws_secretsmanager_secret.aem_pb_custom_header_secret.id
  secret_string = "replace-with-custom-header-details-in-AWS-Console"
}

data "aws_secretsmanager_secret_version" "aem_pb_custom_header_secret_version" {
  secret_id = aws_secretsmanager_secret.aem_pb_custom_header_secret.id
}


####################
# Create Secret for Dynatrace api_token
####################
resource "aws_secretsmanager_secret" "dynatrace_digital_api_token_secret" {
  name                    = "secrets/kv/${local.common_name_prefix}-dynatrace-api-token"
  description             = "Dynatrace api token"
  policy                  = data.aws_iam_policy_document.aem_pb_custom_header_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-dynatrace-api-token"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dynatrace-api-token"
    }    
  )
}

####################
# DE Canada Business Prelive SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_canada_business_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_canada_business_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_canada_business_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_canada_business_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prelive_aem_premium_de_canada_business_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prelive_aem_premium_de_canada_business_ssl_cert_private_key
}


####################
# DE Canada Business Prod SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_canada_business_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_canada_business_ssl_cert_body
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_canada_business_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_canada_business_ssl_cert_chain
}

data "aws_secretsmanager_secret_version" "nrg_prod_aem_premium_de_canada_business_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.nrg_prod_aem_premium_de_canada_business_ssl_cert_private_key
}


####################
# Create Secret value to be encrypted.
#
# Note:
#       This is used to setup the Dynatrace OneAgent servers. The api token will be managed
#       manually outside of Terraform by NRG Digital Platform team
####################
resource "aws_secretsmanager_secret_version" "dynatrace_digital_api_token_secret_version" {
  secret_id     = aws_secretsmanager_secret.dynatrace_digital_api_token_secret.id
  secret_string = "replace-with-Dynatrace-Api-Token-in-AWS-Console"
}

####################
# Get reference to the secret for Dynatrace api_token
####################
data "aws_secretsmanager_secret_version" "dynatrace_digital_api_token_secret_version" {
  secret_id = aws_secretsmanager_secret.dynatrace_digital_api_token_secret.id

  depends_on = [
    aws_secretsmanager_secret_version.dynatrace_digital_api_token_secret_version
  ]
}