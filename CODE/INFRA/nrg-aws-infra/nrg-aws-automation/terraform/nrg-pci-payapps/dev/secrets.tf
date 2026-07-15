####################
# Create Paycc Secret whose values will be managed by Terraform
####################
resource "aws_secretsmanager_secret" "paycc_secrets" {
  name                    = "secrets/kv/app/paycc/common-creds"
  description             = "NRG Digital Paycc Secrets"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-paycc-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-paycc-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "paycc_secrets" {
  secret_id     = aws_secretsmanager_secret.paycc_secrets.id
  secret_string = "replace-custom-values-in-aws-console"
}

####################
# Create Payccr Secret whose values will be managed by Terraform
####################
resource "aws_secretsmanager_secret" "payccr_secrets" {
  name                    = "secrets/kv/app/payccr/common-creds"
  description             = "NRG Digital Payccr Secrets"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-payccr-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-payccr-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "payccr_secrets" {
  secret_id     = aws_secretsmanager_secret.payccr_secrets.id
  secret_string = "replace-custom-values-in-aws-console"
}


####################
# Create Paycc Secret whose values will be managed by Terraform
####################
resource "aws_secretsmanager_secret" "paycc_jwt_secrets" {
  name                    = "secrets/kv/app/paycc/jwt-creds"
  description             = "NRG Digital Paycc JWT Secrets"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-paycc-jwt-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-paycc-jwt-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "paycc_jwt_secrets" {
  secret_id     = aws_secretsmanager_secret.paycc_jwt_secrets.id
  secret_string = "replace-custom-values-in-aws-console"
}



####################
# Create Secret for Dynatrace ActiveGate api_token
####################
resource "aws_secretsmanager_secret" "dynatrace_ag_digital_api_token_secret" {
  name                    = "secrets/kv/dynatrace-activegate-api-token"
  description             = "Dynatrace ActiveGate api token"
  policy                  = data.aws_iam_policy_document.dynatrace_activegate_api_token_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-dynatrace-activegate-api-token"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dynatrace-activegate-api-token"
    }    
  )
}

####################
# Create Secret value to be encrypted.
#
# Note:
#       This is used to setup the Dynatrace ActiveGate servers. The api token will be managed
#       manually outside of Terraform by NRG Digital Platform team
####################
resource "aws_secretsmanager_secret_version" "dynatrace_ag_digital_api_token_secret_version" {
  secret_id     = aws_secretsmanager_secret.dynatrace_ag_digital_api_token_secret.id
  secret_string = "replace-with-Dynatrace-ActiveGate-Api-Token-in-AWS-Console"
}

####################
# Get reference to the secret for Dynatrace ActiveGate api_token
####################
data "aws_secretsmanager_secret_version" "dynatrace_ag_digital_api_token_secret_version" {
  secret_id = aws_secretsmanager_secret.dynatrace_ag_digital_api_token_secret.id

  depends_on = [
    aws_secretsmanager_secret_version.dynatrace_ag_digital_api_token_secret_version
  ]
}