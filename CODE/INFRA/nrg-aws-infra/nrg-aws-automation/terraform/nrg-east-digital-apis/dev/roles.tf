####################
# Invoke Module to create OE Application Role
####################
module "east_digital_api_oe_lambda_execution_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-nrg-east-digital-api-oe-lambda-execution-role-${local.environment}"
  role_description = "${local.app_display_name} OE lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "apigateway.amazonaws.com",
    "scheduler.amazonaws.com"
  ]
  policy_type          = local.policy_type  
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_East_Digital_API_APIGateway_Access     = data.aws_iam_policy_document.oe_api_gateway_access.json
    NRG_East_Digital_API_ParameterStore_Access = data.aws_iam_policy_document.nrg_east_digital_api_parameter_store_access.json
    NRG_East_Digital_API_SecretsManager_access = data.aws_iam_policy_document.nrg_east_digital_api_secrets_manager_access.json
    NRG_East_Digital_API_Lambda_Access         = data.aws_iam_policy_document.nrg_east_digital_api_lambda_execution_access.json
    NRG_East_Digital_API_Auth_Captures_Access  = data.aws_iam_policy_document.nrg_east_digital_api_auth_captures_access.json
    NRG_East_Digital_API_CloudWatch_Access     = data.aws_iam_policy_document.nrg_east_digital_api_cloudwatch_logs_access.json
    NRG_East_Digital_API_Dynamodb_Access       = data.aws_iam_policy_document.nrg_east_digital_api_dynamodb_manager_access.json
    
  }
}
####################
#Lambda Execution role generic for east oe/oam
####################
module "east_digital_api_lambda_execution_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-nrg-east-digital-api-lambda-execution-role-${local.environment}"
  role_description = "${local.app_display_name} lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "apigateway.amazonaws.com",
    "scheduler.amazonaws.com"
  ]
  policy_type          = local.policy_type  
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_East_Digital_API_APIGateway_Access     = data.aws_iam_policy_document.nrg_east_digital_api_gateway_access.json
    NRG_East_Digital_API_ParameterStore_Access = data.aws_iam_policy_document.nrg_east_digital_api_parameter_store_access.json
    NRG_East_Digital_API_SecretsManager_access = data.aws_iam_policy_document.nrg_east_digital_api_secrets_manager_access.json
    NRG_East_Digital_API_Lambda_Access         = data.aws_iam_policy_document.nrg_east_digital_api_lambda_execution_access.json
    NRG_East_Digital_API_Auth_Captures_Access  = data.aws_iam_policy_document.nrg_east_digital_api_auth_captures_access.json
    NRG_East_Digital_API_CloudWatch_Access     = data.aws_iam_policy_document.nrg_east_digital_api_cloudwatch_logs_access.json
    NRG_East_Digital_API_Dynamodb_Access       = data.aws_iam_policy_document.nrg_east_digital_api_dynamodb_manager_access.json
    NRG_East_Digital_API_Additional_Access     = data.aws_iam_policy_document.nrg_east_digital_api_additional_access.json
    
  }
}

####################
# Invoke Module to create Digital API OE Lambda Deploy Role
####################
module "east_digital_api_oe_lambda_deploy_role" {
  source           = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  role_name        = "svc-nrg-digital-api-oe-lambda-deploy-role-${local.environment}"
  role_description = "${local.app_display_name} OE Lambda Deploy Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "apigateway.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_East_Digital_API_APIGateway_Access     = data.aws_iam_policy_document.oe_api_gateway_access.json
    NRG_East_Digital_API_Iam_Access            = data.aws_iam_policy_document.nrg_east_digital_api_iam_access.json
    NRG_East_Digital_API_Lambda_Access         = data.aws_iam_policy_document.nrg_east_digital_api_lambda_execution_access.json
    NRG_East_Digital_API_ParameterStore_Access = data.aws_iam_policy_document.nrg_east_digital_api_parameter_store_access.json
  }
}