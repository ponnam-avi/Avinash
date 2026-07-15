####################
# AWS Cognito user pool for OAM portals
####################
resource "aws_cognito_user_pool" "nrg_nrgp_oam_dev_oam_users" {
  for_each = toset(local.user_api_stacks)
  name     = "${local.common_name_prefix}-oam-users-${each.key}"

  account_recovery_setting {
    recovery_mechanism {
      name     = "verified_email"
      priority = 1
    }
  }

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
    name                     = "name"
    developer_only_attribute = false
    mutable                  = true
    required                 = true
    string_attribute_constraints {
      min_length = 1
      max_length = 256
    }
  }

  schema {
    attribute_data_type      = "String"
    name                     = "first_name"
    developer_only_attribute = false
    mutable                  = true
    string_attribute_constraints {
      min_length = 1
      max_length = 256
    }
  }

  schema {
    attribute_data_type      = "String"
    name                     = "last_name"
    developer_only_attribute = false
    mutable                  = true
    string_attribute_constraints {
      min_length = 1
      max_length = 256
    }
  }

  schema {
    attribute_data_type      = "String"
    name                     = "party_id"
    developer_only_attribute = false
    mutable                  = true
    string_attribute_constraints {
      min_length = 1
      max_length = 256
    }
  }

  schema {
    attribute_data_type      = "Boolean"
    name                     = "is_migrated_x_src"
    developer_only_attribute = false
    mutable                  = true
  }

  password_policy {
    minimum_length                   = local.oam_user_pool_password_policy[each.key].minimum_length
    require_lowercase                = local.oam_user_pool_password_policy[each.key].require_lowercase
    require_numbers                  = local.oam_user_pool_password_policy[each.key].require_numbers
    require_symbols                  = local.oam_user_pool_password_policy[each.key].require_symbols
    require_uppercase                = local.oam_user_pool_password_policy[each.key].require_uppercase
    temporary_password_validity_days = local.oam_user_pool_password_policy[each.key].temporary_password_validity_days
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
      Name           = "${local.common_name_prefix}-oam-users-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-oam-users-${each.key}"
    }
  )
}

####################
# AWS Cognito user pool client for use with Amplify
####################
resource "aws_cognito_user_pool_client" "nrg_nrgp_oam_dev_oam_users_client" {
  for_each            = toset(local.user_api_stacks)
  name                = "${local.common_name_prefix}-oam-users-client-${each.key}"
  user_pool_id        = aws_cognito_user_pool.nrg_nrgp_oam_dev_oam_users[each.key].id
  explicit_auth_flows = local.oam_user_pool_auth_flows[each.key]
}
