####################Role
# Invoke Module to create Lambda Application Role
####################
module "de_canada_prelive_lambda_execution_role" {
  source           = "./modules/cross-account-role"
  role_name        = "svc-de-canada-lambda-execution-role-${local.environment}"
  role_description = "DE Canada Lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com",
    "apigateway.amazonaws.com",
    "rds.amazonaws.com",
    "scheduler.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    DE_Canada_prelive_AccountAPIGateway_Access      = data.aws_iam_policy_document.de_canada_api_gateway_access.json
    DE_Canada_prelive_CognitoUserPool_Access        = data.aws_iam_policy_document.de_canada_cognito_userpool_access.json
    DE_Canada_prelive_DynamoDB_Access               = data.aws_iam_policy_document.de_canada_dynamodb_access.json
    DE_Canada_prelive_ParameterStore_Access         = data.aws_iam_policy_document.de_canada_parameter_store_access.json
    DE_Canada_prelive_SecretsManager_Access         = data.aws_iam_policy_document.de_canada_secrets_manager_access.json
    DE_Canada_prelive_OpenSearch_Access             = data.aws_iam_policy_document.de_canada_oe_opensearch_http_access.json
    DE_Canada_prelive_Lambda_Access                 = data.aws_iam_policy_document.de_canada_lambda_execution_access.json
    DE_Canada_prelive_CloudWatch_Logs_Access        = data.aws_iam_policy_document.de_canada_cloudwatch_logs_access.json
    DE_Canada_prelive_Lambda_CloudWatch_Logs_Access = data.aws_iam_policy_document.de_canada_prelive_lambda_cloudwatch_access.json
    DE_Canada_prelive_Ses_Access                    = data.aws_iam_policy_document.de_canada_ses_access.json
    DE_Canada_prelive_SNS_Access                    = data.aws_iam_policy_document.de_canada_sns_access.json
    DE_Canada_prelive_SQS_Access                    = data.aws_iam_policy_document.de_canada_sqs_access.json
    DE_Canada_prelive_Business_Report_Assets_S3_Access = data.aws_iam_policy_document.de_canada_prelive_business_report_assets_s3_access.json
  }
}

####################
# Invoke Module to create Lambda Deploy Role
####################
module "de_canada_prelive_lambda_deploy_role" {
  source           = "./modules/cross-account-role"
  role_name        = "svc-de-canada-lambda-deploy-role-${local.environment}"
  role_description = "DE Canada Lambda Deploy Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com",
    "apigateway.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    DE_Canada_prelive_AccountAPIGateway_Access = data.aws_iam_policy_document.de_canada_api_gateway_access.json
    DE_Canada_prelive_IAMPassRole_Access       = data.aws_iam_policy_document.de_canada_iam_passrole_access.json
    DE_Canada_prelive_Lambda_Access            = data.aws_iam_policy_document.de_canada_lambda_execution_access.json
    DE_Canada_prelive_ParameterStore_Access    = data.aws_iam_policy_document.de_canada_parameter_store_access.json
  }
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "de_canada_prelive_api_gw_cloudwatch_role" {
  source           = "./modules/cross-account-role"
  role_name        = "${local.company}-${local.brand}-${local.project}-api-gw-cloudwatch-log-role-${local.environment}"
  role_description = "DE Canada prelive Account CloudWatch Log Role"

  trusted_arns = [
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonAPIGatewayPushToCloudWatchLogs"]
  inline_policies      = {}
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "de_canada_ecs_task_execution_role" {
  source           = "./modules/cross-account-role"
  role_name        = "${local.company}-${local.brand}-${local.project}-ecs-task-execution-role-${local.environment}"
  role_description = "DE Canada prelive Account ECS Task execution Role"

  trusted_arns = [
    "ecs-tasks.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonECSTaskExecutionRolePolicy"]
  inline_policies = {
    DE_Canada_prelive_ParameterStore_Access = data.aws_iam_policy_document.de_canada_parameter_store_access.json
    DE_Canada_prelive_SecretsManager_Access = data.aws_iam_policy_document.de_canada_secrets_manager_access.json
  }
}

####################
# Invoke Module to create NRG AEM Lambda@Edge Execution Role used to execute lambda functions at Edge locations
####################
module "lambda_at_edge_execution_role_prelive" {
  source = "./modules/cross-account-role"

  role_name        = "svc-${local.company}-${local.brand}-${local.project}-lambda-at-edge-execution-role-${local.environment}"
  role_description = "NRG Lambda@Edge Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]

  policy_type = local.policy_type
}