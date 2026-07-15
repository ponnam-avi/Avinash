
variable "common_name_prefix" {
  type    = string
  description = "Common name prefix"
}

variable "app_module" {
  type    = string
  description = "name of the user pool"
}

variable "alias_attributes" {
  type    = list(string)
  default = ["email", "preferred_username"]      ## valid options include : array  username, preferred username, email address, or phone number
}

variable "auto_verified_attributes" {             ## valid options are email, phone number. 
  type    = list(string)
  default = ["email"] 
}

variable "username_case_sensitive" {
  type    = bool
  default = false
}

#
# Account Recovery Setting
#
variable "account_recovery_setting" {
  type = string
  description = "variable which decideds if account recovery setting is needed."
  default = null
}

variable "recovery_mechanisms" {
  description = "The list of Account Recovery Options"
  type        = list(any)
  default     = []
}

variable "minimum_length" {
  type        = number
  description = "(Optional) The minimum length of the password policy that you have set."
  default     = 8
}

variable "require_lowercase" {
  type        = bool
  description = "(Optional) Whether you have required users to use at least one lowercase letter in their password."
  default     = true
}

variable "require_numbers" {
  type        = bool
  description = "(Optional) Whether you have required users to use at least one number in their password."
  default     = true
}

variable "require_symbols" {
  type        = bool
  description = "(Optional) Whether you have required users to use at least one symbol in their password."
  default     = true
}

variable "require_uppercase" {
  type        = bool
  description = "(Optional) Whether you have required users to use at least one uppercase letter in their password."
  default     = true
}

variable "temporary_password_validity_days" {
  type        = number
  description = "(Optional) In the password policy you have set, refers to the number of days a temporary password is valid. If the user does not sign-in during this time, their password will need to be reset by an administrator."
  default     = 1
}

variable "string_schemas" {
  description = "A container with the string schema attributes of a user pool. Maximum of 50 attributes"
  type        = list(any)
  default     = []
}


variable "email_sending_account" {
  type        = string
  description = "(Optional) - The email delivery method to use. 'COGNITO_DEFAULT' for the default email functionality built into Cognito or 'DEVELOPER' to use your Amazon SES configuration."
  default     = "DEVELOPER"
}

variable "source_email_arn" {
    type = string
    description = "(Optional) - The ARN of the email source."
    default     = null
}

variable "from_email_address" {
    type = string
    description = "(Optional) - Sender's email address."
    default     = null
}

variable "reply_to_email_address" {
    type = string
    description = "(Optional) - The REPLY-TO email address."
    default     = null
}

variable "email_subject" {
    type = string
    description = "(Optional) The subject line for the email message template."
    default     = "Your Verification Code"
}

variable "email_message" {
    type = string
    description = "(Optional) - You can customize this message with HTML. The {####} variable is the user's verification code and must be kept in the message."
    default     = "Your verification code is {####}."
}

variable "allow_admin_create_user_only" {
  type        = bool
  description = "(Optional) - Set to True if only the administrator is allowed to create user profiles. Set to False if users can sign themselves up via an app."
  default     = false
}

variable "invitation_email_subject" {
  type        = string
  description = "(Optional) - The subject for email messages."
  default     = "Your new account."
}

variable "invitation_email_message" {
  type        = string
  description = "(Optional) - You can customize this message with HTML. The {username} and {####} variables are the user's primary sign-in alias and password, and must be kept in the message."
  default     = "Your username is {username} and your temporary password is '{####}'."
}

variable "invitation_sms_message" {
  type        = string
  description = "(Optional) - The message template for SMS messages. Must contain {username} and {####} placeholders, for username and temporary password, respectively."
  default     = "Your username is {username} and your temporary password is '{####}'."
}

# lambda_config
variable "lambda_config" {
  description = "A container for the AWS Lambda triggers associated with the user pool"
  type        = any
  default     = {}
}
variable "lambda_config_pre_authentication" {
  description = "A pre-authentication AWS Lambda trigger"
  type        = string
  default     = null
}
variable "lambda_config_post_authentication" {
  description = "A post-authentication AWS Lambda trigger"
  type        = string
  default     = null
}
variable "lambda_config_user_migration" {
  description = "The user migration Lambda config type"
  type        = string
  default     = null
}
variable "cognito_tags" {
    type = map(string)
    description = "cognito user pool Tags"
}
variable "lambda_config_pre_sign_up" {
  description = "A Pre-registration AWS Lambda trigger"
  type        = string
  default     = null
}
variable "lambda_config_custom_message" {
  description = "A Custom Message AWS Lambda trigger"
  type        = string
  default     = null
}
variable "lambda_config_post_confirmation" {
  description = "Post-confirmation AWS Lambda trigger"
  type        = string
  default     = null
}

# Congnito App Client variables

variable "cognito_app_client_auth_flows" {
  description = "List of explicit authentication flows"
  type        = list(string)
  default     = [
    "ALLOW_CUSTOM_AUTH",
    "ALLOW_USER_PASSWORD_AUTH",
    "ALLOW_USER_SRP_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH"
  ]
}

variable "cognito_app_client_behavior" {
  description = "App client behavior settings"
  type        = map(string)
  default = {}  
 }


variable "prevent_user_existence_errors" {
  type = string
  default = "ENABLED"
} 
variable "id_token_validity"  {
  type = number
  default = 30
} 
variable "access_token_validity" {
  type = number
  default = 30
} 

variable "refresh_token_validity" {
    type = number
    default = 1
} 

 variable "access_token_validity_units" {
  type = string
  default = "minutes"
 }
 variable "id_token_validity_units" {
  type = string
  default = "minutes"
 }
 variable "refresh_token_validity_units" {
  type = string
  default = "days"
 }

variable "create_default_app_client" {
    type = bool
    description = "Determines whether to create app client with default configs."
    default = "true"
}