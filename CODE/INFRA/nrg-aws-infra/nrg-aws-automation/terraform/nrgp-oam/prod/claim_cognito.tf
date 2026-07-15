####################
# AWS Cognito user pool for claim API
####################
resource "aws_cognito_user_pool" "nrg_nrgp_oam_prod_oam_claim" {
  name     = "${local.common_name_prefix}-oam-claim"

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

  password_policy {
    minimum_length                   = local.oam_claim_pool_password_policy.minimum_length
    require_lowercase                = local.oam_claim_pool_password_policy.require_lowercase
    require_numbers                  = local.oam_claim_pool_password_policy.require_numbers
    require_symbols                  = local.oam_claim_pool_password_policy.require_symbols
    require_uppercase                = local.oam_claim_pool_password_policy.require_uppercase
    temporary_password_validity_days = local.oam_claim_pool_password_policy.temporary_password_validity_days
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
      Name           = "${local.common_name_prefix}-oam-claim"
      OWResourceName = "${local.resource_name_prefix}-oam-claim"
    }
  )
}

####################
# AWS Cognito user pool client for claim API
####################
resource "aws_cognito_user_pool_client" "nrg_nrgp_oam_prod_oam_claim_client" {
  name                = "${local.common_name_prefix}-oam-users-claim"
  user_pool_id        = aws_cognito_user_pool.nrg_nrgp_oam_prod_oam_claim.id
  explicit_auth_flows = local.oam_claim_pool_auth_flows
}
