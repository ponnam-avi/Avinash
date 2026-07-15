####################
# Invoke Module to create OE Application Role
####################
module "nrg_east_mynrgapp_lambda_execution_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-east_mynrgapp_dev-lambda-execution-role-${local.environment}"
  role_description = "${local.project} nrg-east-mynrgapp-lambda-execution-role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    EAST_MYNRGAPP_APIGateway_Access = data.aws_iam_policy_document.nrg_east_mynrgapp_api_gateway_access.json
    EAST_MYNRGAPP_Lambda_Access     = data.aws_iam_policy_document.nrg_east_mynrgapp_lambda_execution_access.json
    EAST_MYNRGAPP_SQS_Access        = data.aws_iam_policy_document.nrg_east_mynrgapp_sqs_access.json
    EAST_MYNRGAPP_SNS_Access        = data.aws_iam_policy_document.nrg_east_mynrgapp_sns_access.json
    EAST_MYNRGAPP_SES_Access        = data.aws_iam_policy_document.nrg_east_mynrgapp_ses_access.json
    EAST_MYNRGAPP_Additional_Access = data.aws_iam_policy_document.nrg_east_lambda_execution_role_additional_access.json
    EAST_MYNRGAPP_SECRETS_ACCESS    = data.aws_iam_policy_document.nrg_east_mynrgapp_secrets_manager_access.json
  }
}

####################
# Invoke Module to create Digital API OE Lambda Deploy Role
####################
module "nrg_east_mynrgapp_lambda_deploy_role" {
  source           = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  role_name        = "svc-nrg-east-mynrgapp-lambda-deploy-role-${local.environment}"
  role_description = "${local.project} OE Lambda Deploy Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "apigateway.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    EAST_MYNRGAPP_APIGateway_Access     = data.aws_iam_policy_document.nrg_east_mynrgapp_api_gateway_access.json
    EAST_MYNRGAPP_Iam_Access            = data.aws_iam_policy_document.nrg_east_mynrgapp_iam_access.json
    EAST_MYNRGAPP_Lambda_Access         = data.aws_iam_policy_document.nrg_east_mynrgapp_lambda_execution_access.json
    EAST_MYNRGAPP_ParameterStore_Access = data.aws_iam_policy_document.nrg_east_mynrgapp_parameter_store_access.json
  }
}

###################
# IAM Role for userpool migration 
###################

module "nrg_east_mynrgapp_userpool_migration_role" {
  source           = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  role_name        = "svc-nrg-east-mynrgapp-userpool-migration-role-${local.environment}"
  role_description = "${local.project} Userpool Migration Role"

  trusted_arns = [
    "cognito-idp.amazonaws.com"
  ]

  policy_type          = local.policy_type
  inline_policies = {
    ##EAST_MYNRGAPP_Cognito_Userpool_Migration_Access = data.aws_iam_policy_document.nrg_east_mynrgapp_userpool_migration_access.json
    EAST_MYNRGAPP_Cognito_Cloudwatch_Access = data.aws_iam_policy_document.nrg_east_mynrgapp_cloudwatch_log_access.json
  }
}