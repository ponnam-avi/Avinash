####################
# AWS Cognito user pool for temporary authentication
####################
resource "aws_cognito_user_pool" "nrg_nrgp_oam_dev_oam_tempauth" {
  for_each = toset(local.tempauth_pool_stacks)
  name     = "${local.common_name_prefix}-oam-tempauth-${each.key}"

  schema {
    attribute_data_type      = "String"
    name                     = "email"
    developer_only_attribute = false
    mutable                  = true
    required                 = true
    string_attribute_constraints {
      min_length = 1
      max_length = 2048
    }
  }

  schema {
    attribute_data_type      = "String"
    name                     = "key_name"
    developer_only_attribute = false
    mutable                  = true
    required                 = false
    string_attribute_constraints {
      min_length = 1
      max_length = 2048
    }
  }

  schema {
    attribute_data_type      = "String"
    name                     = "key_value"
    developer_only_attribute = false
    mutable                  = true
    required                 = false
    string_attribute_constraints {
      min_length = 1
      max_length = 2048
    }
  }

  password_policy {
    minimum_length                   = local.oam_tempauth_pool_password_policy[each.key].minimum_length
    require_lowercase                = local.oam_tempauth_pool_password_policy[each.key].require_lowercase
    require_numbers                  = local.oam_tempauth_pool_password_policy[each.key].require_numbers
    require_symbols                  = local.oam_tempauth_pool_password_policy[each.key].require_symbols
    require_uppercase                = local.oam_tempauth_pool_password_policy[each.key].require_uppercase
    temporary_password_validity_days = local.oam_tempauth_pool_password_policy[each.key].temporary_password_validity_days
  }

  username_configuration {
    case_sensitive = false
  }

  username_attributes = ["email"]
  auto_verified_attributes = ["email"]

  email_configuration {
    email_sending_account = "DEVELOPER"
    source_arn            = aws_ses_email_identity.nrg_nrgp_oam_dev_customer_care_identity[each.key].arn
  }

  lifecycle {
    ignore_changes = [
      account_recovery_setting,
      lambda_config
    ]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-oam-tempauth-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-oam-tempauth-${each.key}"
    }
  )
}

####################
# AWS Cognito user pool client for temporary authentication
####################
resource "aws_cognito_user_pool_client" "nrg_nrgp_oam_dev_oam_tempauth_client" {
  for_each            = toset(local.tempauth_pool_stacks)
  name                = "${local.common_name_prefix}-oam-users-tempauth-${each.key}"
  user_pool_id        = aws_cognito_user_pool.nrg_nrgp_oam_dev_oam_tempauth[each.key].id
  explicit_auth_flows = local.oam_tempauth_pool_auth_flows[each.key]
}
