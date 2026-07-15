####################
# Invoke Module to create Lambda Application Role
####################
module "homeprotection_stage_nrgp_hpwl_lambda_execution_role" {
  source           = "../../modules/cross-account-role"
  role_name        = "svc-homeprotection-nrgp-hpwl-lambda-execution-role-stage"
  role_description = "NRG Protects HPWL Lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com",
    "apigateway.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies_lambda
  inline_policies = {
    NRGP_HPWL_Stage_APIGateway_Access      = data.aws_iam_policy_document.nrgp_hpwl_api_gateway_access.json
    NRGP_HPWL_Stage_ParameterStore_Access  = data.aws_iam_policy_document.nrgp_hpwl_parameter_store_access.json
    NRGP_HPWL_Stage_SecretsManager_Access  = data.aws_iam_policy_document.nrgp_hpwl_secrets_manager_access.json
    NRGP_HPWL_Stage_Lambda_Access          = data.aws_iam_policy_document.nrgp_hpwl_lambda_execution_access.json
    NRGP_HPWL_Stage_CloudWatch_Logs_Access = data.aws_iam_policy_document.nrgp_hpwl_cloudwatch_logs_access.json
    NRGP_HPWL_Stage_Cognito_Admin_Access   = data.aws_iam_policy_document.nrgp_hpwl_cognito_admin_access.json
    NRGP_HPWL_Stage_SES_Access             = data.aws_iam_policy_document.nrgp_hpwl_ses_access.json
  }
}

####################
# Invoke Module to create CloudWatch EventBridge role
####################
module "homeprotection_stage_nrgp_hpwl_event_bridge_role" {
  source           = "../../modules/cross-account-role"
  role_name        = "svc-homeprotection-nrgp-hpwl-event-bridge-role-stage"
  role_description = "NRG Protects HPWL CloudWatch Event Bridge Role"

  trusted_arns = [
    "scheduler.amazonaws.com",
    "events.amazonaws.com"
  ]

  policy_type     = local.policy_type
  inline_policies = {
    NRGP_HPWL_Stage_Lambda_Access = data.aws_iam_policy_document.nrgp_hpwl_lambda_execution_access.json
  }
}

####################
# Invoke Module to create Lambda Deploy Role
####################
module "homeprotection_stage_nrgp_hpwl_lambda_deploy_role" {
  source           = "../../modules/cross-account-role"
  role_name        = "svc-homeprotection-nrgp-hpwl-lambda-deploy-role-stage"
  role_description = "NRG Protects HPWL Lambda Deploy Role"

  trusted_arns = [
    "lambda.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies_lambda
  inline_policies = {
    NRGP_HPWL_Compareplans_Stage_APIGateway_Access = data.aws_iam_policy_document.nrgp_hpwl_api_gateway_access.json
    NRGP_HPWL_Compareplans_Stage_IAM_Access        = data.aws_iam_policy_document.nrgp_hpwl_iam_access.json
    NRGP_HPWL_Compareplans_Stage_Lambda_Access     = data.aws_iam_policy_document.nrgp_hpwl_lambda_execution_access.json
  }
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "homeprotection_stage_nrgp_hpwl_cloudwatch_role" {
  source           = "../../modules/cross-account-role"
  role_name        = "${local.company}-${local.brand}-${local.project}-cloudwatch-log-role-${local.environment}"
  role_description = "NRG Protects HPWL Stage Account CloudWatch Log Role"

  trusted_arns = [
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonAPIGatewayPushToCloudWatchLogs"]
  inline_policies      = {}
}
