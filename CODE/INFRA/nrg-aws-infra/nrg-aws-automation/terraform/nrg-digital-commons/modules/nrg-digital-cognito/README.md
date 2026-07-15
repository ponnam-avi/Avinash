# cross-account-role

AWS cognito Module 

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| alias\_attributes | Users have multiple sign-in attributes | string | n/a | NO
| recovery\_mechanism | preferred method of account recovery and its priority | string or number | n/a | No
| auto\_verified\_attributes | The attributes that are auto-verified in a user pool | string or number | n/a | No
| password\_policy :
| minimum\_length | password length | number | 8 | No
| require\_lowercase | lowercase letters in password | bool | n/a | no
| require\_numbers | numbers in password | bool | n/a | no
| require\_symbols | special chars in password | bool | n/a | no
| require\_uppercase | uppercase letters in password | bool | n/a | no
| temporary\_password\_validity\_days | validity of temp password in days | number | 7 | No
| case\_sensitive | defines if username is case sensitive | bool | n/a | No
| schema | attribute schema contains standard attributes, custom attributes | map | n/a |No
| attribute\_data\_type | A list of the user attributes and their properties in your user pool | string | n/a | No
| name | name of the user pool attribute | string | n/a | No 
| developer\_only\_attribute | If set to true, this attribute can only be modified by an administrator | bool | n/a | No
| mutable | user pool attribute mapped from an idp must be mutable, else cognito throws an error | bool | n/a | No 
| required | Specifies attribute is required. If set to true & the user doesn't provide a value, registration or sign-in will fail | bool | n/a | No
| string\_attribute\_constraints |Specifies the constraints for an attribute of the string type | Number | n/a | No
| email\_configuration :
| email\_sending\_account | specify what type of email account is being used (Cognito default or SES) | string | n/a | No
| source\_arn | arn of the email identity | string | n/a | No
| from\_email\_address | sender’s email address | string | n/a | No 
| reply\_to\_email\_address | The destination to which the receiver of the email should reply | string | n/a | No 
| verification\_message\_template : (You can set below options only if the value of EmailSendingAccount is DEVELOPER)
| email\_subject | The subject line for the email message template | string | n/a | No 
| email\_message | The template for email messages that Amazon Cognito sends to your users.  | string | n/a | No
| admin\_create\_user_config :
| allow_admin_create_user_only | Set to True if only the administrator is allowed to create user profiles | bool | n/a | No 
| invite\_message\_template | messages related to the invitations you send | string | n/a | No 
| Lambda\_config :
| user\_migration | if cogito trigger is enabled, the lambda function defined is assigned to user migration | string | n/a | No
| post\_authentication | if cogito trigger is enabled, the lambda function defined is assigned to post_authentication | string | n/a | No 
| lifecycle | this value set to ignore changes related to account recovery setting | n/a | n/a | No
| explicit\_auth\_flows | The authentication flows that you want your user pool client to support | string | ALLOW_CUSTOM_AUTH, ALLOW_USER_PASSWORD_AUTH, ALLOW_USER_SRP_AUTH, ALLOW_REFRESH_TOKEN_AUTH | No
| prevent\_user\_existence\_errors | when set to ENABLED and the user doesn't exist, authentication returns an error indicating either the username or password was incorrect | string | ENABLED | No 
| id\_token\_validity | The ID token time limit. After this limit expires, your user can't use their ID token | number | 60 (min) | No
| access\_token\_validity | The access token time limit. After this limit expires, your user can't use their access token | number | 3600 (min) | No 
| refresh\_token\_validity | The refresh token time limit. After this limit expires, your user can't use their refresh token | number | 30 (days) | No

## Outputs

| Name | Description |
|------|-------------|
| userpool\_arn | ARN of the userpool created |
| userpool\_id | id of the userpool created |

## Usage:

```json
module "cognito_user_pool" {
  source = "../"  # path of our module

  company     = "MyCompany"
  brand       = "MyBrand"
  project     = "MyProject"
  environment = "Development"

  cognito_password_policy = {
    minimum_length                   = 12
    require_lowercase                = true
    require_numbers                  = true
    require_symbols                  = true
    require_uppercase                = true
    temporary_password_validity_days = 10
  }

  alias_attributes = ["email", "preferred_username"]

  auto_verified_attributes = ["email"]

  username_case_sensitive = false

  custom_schemas = [
    {
      attribute_data_type            = "String"
      name                           = "customer_name"
      developer_only_attribute       = false
      mutable                        = true
      required                       = false
      string_attribute_constraints = {
        min_length = 1
        max_length = 256
      }
    }
  ]
}
```