####################
# AWS Cognito user pool for OAM portals
####################
resource "aws_cognito_user_pool" "nrg_nrgp_oam_prod_oam_users" {
  name     = "${local.common_name_prefix}-oam-users"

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

  password_policy {
    minimum_length                   = local.oam_user_pool_password_policy.minimum_length
    require_lowercase                = local.oam_user_pool_password_policy.require_lowercase
    require_numbers                  = local.oam_user_pool_password_policy.require_numbers
    require_symbols                  = local.oam_user_pool_password_policy.require_symbols
    require_uppercase                = local.oam_user_pool_password_policy.require_uppercase
    temporary_password_validity_days = local.oam_user_pool_password_policy.temporary_password_validity_days
  }

  username_configuration {
    case_sensitive = false
  }

  username_attributes = ["email"]
  auto_verified_attributes = ["email"]

  email_configuration {
    email_sending_account = "DEVELOPER"
    source_arn            = aws_ses_domain_identity.nrg_nrgp_oam_prod_cognito_identity.arn
    from_email_address    = local.oam_user_pool_from_email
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
      Name           = "${local.common_name_prefix}-oam-users"
      OWResourceName = "${local.resource_name_prefix}-oam-users"
    }
  )
}

####################
# AWS Cognito user pool client for use with Amplify
####################
resource "aws_cognito_user_pool_client" "nrg_nrgp_oam_prod_oam_users_client" {
  name                = "${local.common_name_prefix}-oam-users-client"
  user_pool_id        = aws_cognito_user_pool.nrg_nrgp_oam_prod_oam_users.id
  explicit_auth_flows = local.oam_user_pool_auth_flows
}

####################
# SES sender domain identity for Cognito user pool
####################
resource "aws_ses_domain_identity" "nrg_nrgp_oam_prod_cognito_identity" {
  domain = local.oam_user_pool_ses_identity
}
