####################
# Create AWS Cognito User Pool
####################
resource "aws_cognito_user_pool" "cni_stage_user_pool" {
  name = "${local.company}-${local.brand}-${local.project}-${local.environment}-cognito-userpool"

  password_policy {
    minimum_length                   = 12
    require_lowercase                = local.cognito_password_policy.require_lowercase
    require_numbers                  = local.cognito_password_policy.require_numbers
    require_symbols                  = local.cognito_password_policy.require_symbols
    require_uppercase                = local.cognito_password_policy.require_uppercase
    temporary_password_validity_days = local.cognito_password_policy.temporary_password_validity_days
  }

  schema {
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = false
    ##Anand -- I believe this needs to be changed to CNI specific with its own schema
    name     = "businessDigital"
    required = false
    string_attribute_constraints {
      min_length = 6
      max_length = 32
    }
  }

  username_configuration {
    case_sensitive = false
  }

  username_attributes = ["email"]

  # email_configuration {
  #   email_sending_account = "DEVELOPER"
  #   source_arn            = aws_ses_email_identity.customer_care.arn
  # }

  # Account Recovery settings are set by default on user pool if not specified. Terraform detects drift so since we are not configuring via Terraform
  # we are going to ignore so Terraform will have clean plans.
  lifecycle {
    ignore_changes = [
      account_recovery_setting
    ]
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-businessapi-congito-user-pool"
  })
}

####################
# Create AWS Cognito User Pool Client for use with Amplify
####################
resource "aws_cognito_user_pool_client" "cni_stage_user_pool_client" {
  name = "${local.company}-${local.brand}-${local.project}-${local.environment}-cognito-userpool-client"

  user_pool_id = aws_cognito_user_pool.cni_stage_user_pool.id

  explicit_auth_flows = local.cognito_auth_flows
}
