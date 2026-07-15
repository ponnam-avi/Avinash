resource "aws_cognito_user_pool" "cognito_user_pool" {
  
  name = "${var.common_name_prefix}-${var.app_module}-cognito-user-pool"
  alias_attributes = var.alias_attributes
  auto_verified_attributes = var.auto_verified_attributes  ## This option is needed to confirm user & enable recovery from forgot password
  username_configuration {
    case_sensitive = var.username_case_sensitive
  }

  password_policy {
    minimum_length                   = var.minimum_length
    require_lowercase                = var.require_lowercase
    require_numbers                  = var.require_numbers
    require_symbols                  = var.require_symbols
    require_uppercase                = var.require_uppercase
    temporary_password_validity_days = var.temporary_password_validity_days
  }

  email_configuration {
    email_sending_account  = var.email_sending_account
    source_arn             = var.source_email_arn
    from_email_address     = var.from_email_address
    reply_to_email_address = var.reply_to_email_address
  }

  verification_message_template {
    email_subject = var.email_subject
    email_message = var.email_message
  }
  admin_create_user_config {
    allow_admin_create_user_only = var.allow_admin_create_user_only
    invite_message_template {
      email_subject = var.invitation_email_subject
      email_message = var.invitation_email_message
      sms_message   = var.invitation_sms_message
    }
  }

  # lambda_config
  dynamic "lambda_config" {
    for_each = var.lambda_config == null || length(var.lambda_config) == 0 ? [] : [1]
    content {
      pre_authentication             = lookup(var.lambda_config, "pre_authentication", var.lambda_config_pre_authentication)
      post_authentication            = lookup(var.lambda_config, "post_authentication", var.lambda_config_post_authentication)
      user_migration                 = lookup(var.lambda_config, "user_migration", var.lambda_config_user_migration)
      pre_sign_up                    = lookup(var.lambda_config, "pre_sign_up", var.lambda_config_pre_sign_up)
      custom_message                 = lookup(var.lambda_config, "custom_message", var.lambda_config_custom_message)     
      post_confirmation              = lookup(var.lambda_config, "post_confirmation", var.lambda_config_post_confirmation) 
    }
  }

  # schema (String)
  dynamic "schema" {
    for_each = var.string_schemas == null ? [] : var.string_schemas
    content {
      attribute_data_type      = lookup(schema.value, "attribute_data_type")
      developer_only_attribute = lookup(schema.value, "developer_only_attribute")
      mutable                  = lookup(schema.value, "mutable")
      name                     = lookup(schema.value, "name")
      required                 = lookup(schema.value, "required")

      # string_attribute_constraints
      dynamic "string_attribute_constraints" {
        for_each = length(keys(lookup(schema.value, "string_attribute_constraints", {}))) == 0 ? [] : [lookup(schema.value, "string_attribute_constraints", {})]
        content {
          min_length = lookup(string_attribute_constraints.value, "min_length", null)
          max_length = lookup(string_attribute_constraints.value, "max_length", null)
        }
      }
    }
  }

  # account_recovery_setting
  dynamic "account_recovery_setting" {
    for_each = length(var.recovery_mechanisms) == 0 ? [] : [1]
    content {
      # recovery_mechanism
      dynamic "recovery_mechanism" {
        for_each = var.recovery_mechanisms
        content {
          name     = lookup(recovery_mechanism.value, "name")
          priority = lookup(recovery_mechanism.value, "priority")
        }
      }
    }
  }

  deletion_protection = "ACTIVE"

  tags = var.cognito_tags
}

##
# Cognito App Client 
##
resource "aws_cognito_user_pool_client" "cognito_user_pool_client" {
  count        = var.create_default_app_client ? 1 : 0
  name         = "${var.common_name_prefix}-${var.app_module}-cognito-user-pool-client"
  user_pool_id = aws_cognito_user_pool.cognito_user_pool.id
  ## app client pool properties
  explicit_auth_flows           = var.cognito_app_client_auth_flows
  prevent_user_existence_errors = lookup(var.cognito_app_client_behavior,"prevent_user_existence_errors", var.prevent_user_existence_errors)
  id_token_validity             = lookup(var.cognito_app_client_behavior,"id_token_validity", var.id_token_validity)
  access_token_validity         = lookup(var.cognito_app_client_behavior,"access_token_validity", var.access_token_validity)
  refresh_token_validity        = lookup(var.cognito_app_client_behavior,"refresh_token_validity", var.refresh_token_validity)
  
  ## valid values are: seconds | minutes | hours | days
  token_validity_units {
    access_token  = var.access_token_validity_units
    id_token      = var.id_token_validity_units
    refresh_token = var.refresh_token_validity_units
  }
}
