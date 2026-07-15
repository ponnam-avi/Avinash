####################
# Create AWS Cognito User Pool - for DERS
####################
resource "aws_cognito_user_pool" "de_canada_ders_user_pool" {
  name = "${local.company}-${local.brand}-${local.project}-${local.environment}-ders-cognito-user-pool"

  # sign in experience
  alias_attributes = ["email", "preferred_username"]

  password_policy {
    minimum_length                   = local.cognito_password_policy.minimum_length
    require_lowercase                = local.cognito_password_policy.require_lowercase
    require_numbers                  = local.cognito_password_policy.require_numbers
    require_symbols                  = local.cognito_password_policy.require_symbols
    require_uppercase                = local.cognito_password_policy.require_uppercase
    temporary_password_validity_days = local.cognito_password_policy.temporary_password_validity_days
  }

  account_recovery_setting {
    recovery_mechanism {
      name     = "verified_email"
      priority = 1
    }
  }

  # sign up experience
  auto_verified_attributes = ["email"]

  username_configuration {
    case_sensitive = false
  }

  ## standard attributes required during user pool creation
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

  ## custom attibutes
  schema {
    attribute_data_type      = "String"
    name                     = "person_bp"
    developer_only_attribute = false
    mutable                  = true
    required                 = false
    string_attribute_constraints {
      min_length = 1
      max_length = 256
    }
  }

  schema {
    attribute_data_type      = "String"
    name                     = "account_type"
    developer_only_attribute = false
    mutable                  = true
    required                 = false
    string_attribute_constraints {
      min_length = 1
      max_length = 256
    }
  }

  schema {
    attribute_data_type      = "String"
    name                     = "attr_1"
    developer_only_attribute = false
    mutable                  = true
    required                 = false
    string_attribute_constraints {
      min_length = 1
      max_length = 256
    }
  }

  # messaging experience
  email_configuration {
    email_sending_account  = "DEVELOPER"
    source_arn             = aws_ses_email_identity.ders_cognito_from_email.arn
    from_email_address     = local.ders_cognito_messaging_config.cognito_from_email
    reply_to_email_address = local.ders_cognito_messaging_config.cognito_from_email
  }

  verification_message_template {
    email_subject = local.ders_cognito_messaging_config.cognito_email_verification_subject
    email_message = local.ders_cognito_messaging_config.cognito_email_verification_message
  }
  admin_create_user_config {
    allow_admin_create_user_only = false
    invite_message_template {
      email_subject = local.ders_cognito_messaging_config.cognito_email_invitation_subject
      email_message = local.ders_cognito_messaging_config.cognito_email_invitation_message
      sms_message   = local.ders_cognito_messaging_config.cognito_sms_invitation_message
    }
  }

  # Cognito User Pool Properties and Integrations
  lambda_config {
    post_authentication = local.cognito_integrations.is_cognito_trigger_enabled ? local.cognito_integrations.post_authentication_function : null
    pre_sign_up         = local.cognito_integrations.is_cognito_trigger_enabled ? local.cognito_integrations.pre_sign_up_function : null
  }

  # Account Recovery settings are set by default on user pool if not specified. Terraform detects drift so since we are not configuring via Terraform
  # we are going to ignore so Terraform will have clean plans.
  lifecycle {
    ignore_changes = [
      account_recovery_setting
    ]
  }

  deletion_protection = "ACTIVE"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-ders-cognito-user-pool"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ders-cognito-user-pool"
    }
  )
}

####################
# Create AWS Cognito User Pool Client for use with Amplify - for DERS
####################
resource "aws_cognito_user_pool_client" "de_canada_ders_user_pool_client" {
  name         = "${local.company}-${local.brand}-${local.project}-${local.environment}-ders-cognito-userpool-client"
  user_pool_id = aws_cognito_user_pool.de_canada_ders_user_pool.id
  //set explicit properties for the app client pool
  explicit_auth_flows           = local.cognito_auth_flows
  prevent_user_existence_errors = local.cognito_app_client_behavior.prevent_user_existence_errors
  id_token_validity             = local.cognito_app_client_behavior.id_token_validity
  access_token_validity         = local.cognito_app_client_behavior.access_token_validity
  refresh_token_validity        = local.cognito_app_client_behavior.refresh_token_validity

  // valid values are: seconds | minutes | hours | days
  token_validity_units {
    access_token  = "minutes"
    id_token      = "minutes"
    refresh_token = "days"
  }
}

####################
# Create AWS Cognito User Pool - for DEP
####################

resource "aws_cognito_user_pool" "de_canada_dep_user_pool" {
  name = "${local.company}-${local.brand}-${local.project}-${local.environment}-dep-cognito-user-pool"

  # sign in experience
  alias_attributes = ["email", "preferred_username"]

  password_policy {
    minimum_length                   = local.cognito_password_policy.minimum_length
    require_lowercase                = local.cognito_password_policy.require_lowercase
    require_numbers                  = local.cognito_password_policy.require_numbers
    require_symbols                  = local.cognito_password_policy.require_symbols
    require_uppercase                = local.cognito_password_policy.require_uppercase
    temporary_password_validity_days = local.cognito_password_policy.temporary_password_validity_days
  }

  account_recovery_setting {
    recovery_mechanism {
      name     = "verified_email"
      priority = 1
    }
  }

  # sign up experience
  auto_verified_attributes = ["email"]

  username_configuration {
    case_sensitive = false
  }

  ## standard attributes required during user pool creation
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

  ## custom attibutes
  schema {
    attribute_data_type      = "String"
    name                     = "person_bp"
    developer_only_attribute = false
    mutable                  = true
    required                 = false
    string_attribute_constraints {
      min_length = 1
      max_length = 256
    }
  }

  schema {
    attribute_data_type      = "String"
    name                     = "account_type"
    developer_only_attribute = false
    mutable                  = true
    required                 = false
    string_attribute_constraints {
      min_length = 1
      max_length = 256
    }
  }

  schema {
    attribute_data_type      = "String"
    name                     = "attr_1"
    developer_only_attribute = false
    mutable                  = true
    required                 = false
    string_attribute_constraints {
      min_length = 1
      max_length = 256
    }
  }
  # messaging experience
  email_configuration {
    email_sending_account  = "DEVELOPER"
    source_arn             = aws_ses_email_identity.dep_cognito_from_email.arn
    from_email_address     = local.dep_cognito_messaging_config.cognito_from_email
    reply_to_email_address = local.dep_cognito_messaging_config.cognito_from_email
  }

  verification_message_template {
    email_subject = local.dep_cognito_messaging_config.cognito_email_verification_subject
    email_message = local.dep_cognito_messaging_config.cognito_email_verification_message
  }
  admin_create_user_config {
    allow_admin_create_user_only = false
    invite_message_template {
      email_subject = local.dep_cognito_messaging_config.cognito_email_invitation_subject
      email_message = local.dep_cognito_messaging_config.cognito_email_invitation_message
      sms_message   = local.dep_cognito_messaging_config.cognito_sms_invitation_message
    }
  }

  # Cognito User Pool Properties and Integrations
  lambda_config {
    post_authentication = local.cognito_integrations.is_cognito_trigger_enabled ? local.cognito_integrations.post_authentication_function : null
    pre_sign_up         = local.cognito_integrations.is_cognito_trigger_enabled ? local.cognito_integrations.pre_sign_up_function : null
  }
  # Account Recovery settings are set by default on user pool if not specified. Terraform detects drift so since we are not configuring via Terraform
  # we are going to ignore so Terraform will have clean plans.
  lifecycle {
    ignore_changes = [
      account_recovery_setting
    ]
  }

  deletion_protection = "ACTIVE"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-dep-cognito-user-pool"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dep-cognito-user-pool"
    }
  )
}

####################
# Create AWS Cognito User Pool Client for use with Amplify - for DEP
####################
resource "aws_cognito_user_pool_client" "de_canada_dep_user_pool_client" {
  name         = "${local.company}-${local.brand}-${local.project}-${local.environment}-dep-cognito-userpool-client"
  user_pool_id = aws_cognito_user_pool.de_canada_dep_user_pool.id
  //set explicit properties for the app client pool
  explicit_auth_flows           = local.cognito_auth_flows
  prevent_user_existence_errors = local.cognito_app_client_behavior.prevent_user_existence_errors
  id_token_validity             = local.cognito_app_client_behavior.id_token_validity
  access_token_validity         = local.cognito_app_client_behavior.access_token_validity
  refresh_token_validity        = local.cognito_app_client_behavior.refresh_token_validity

  // valid values are: seconds | minutes | hours | days
  token_validity_units {
    access_token  = "minutes"
    id_token      = "minutes"
    refresh_token = "days"
  }
}
