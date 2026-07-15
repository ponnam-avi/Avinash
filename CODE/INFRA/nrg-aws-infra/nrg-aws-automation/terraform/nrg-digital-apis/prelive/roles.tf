####################
# Invoke Module to create OE Application Role
####################
module "digital_api_oe_lambda_execution_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-nrg-digital-api-oe-lambda-execution-role-${local.environment}"
  role_description = "${local.app_display_name} OE lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "rds.amazonaws.com",
    "apigateway.amazonaws.com",
    "states.amazonaws.com",
    "sqs.amazonaws.com",
    "scheduler.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_Digital_API_APIGateway_Access     = data.aws_iam_policy_document.oe_api_gateway_access.json
    NRG_Digital_API_DynamoDB_Access       = data.aws_iam_policy_document.oe_dynamodb_access.json
    NRG_Digital_API_ParameterStore_Access = data.aws_iam_policy_document.nrg_digital_api_parameter_store_access.json
    NRG_Digital_API_SecretsManager_access = data.aws_iam_policy_document.nrg_digital_api_secrets_manager_access.json
    NRG_Digital_API_OpenSearch_Access     = data.aws_iam_policy_document.nrg_digital_api_opensearch_http_access.json
    NRG_Digital_API_Lambda_Access         = data.aws_iam_policy_document.nrg_digital_api_lambda_execution_access.json
    NRG_Digital_API_S3_OE_Plan_Access     = data.aws_iam_policy_document.nrg_digital_api_s3_oe_plan_documents_access.json
    NRG_Digital_API_Mobile_API_S3_Access  = data.aws_iam_policy_document.nrg_digital_api_mobile_api_s3_access.json
    NRG_Digital_API_Sms_API_Access        = data.aws_iam_policy_document.nrg_digital_api_sms_api_access.json
    NRG_Digital_API_Auth_Captures_Access  = data.aws_iam_policy_document.nrg_digital_api_auth_captures_access.json
    NRG_Digital_API_Vivint_VPP_Access     = data.aws_iam_policy_document.nrg_digital_api_vivint_vpp_access.json
    NRG_Digital_API_SQS_Access            = data.aws_iam_policy_document.nrg_digital_api_sqs_access.json
    NRG_Digital_API_SNS_Access            = data.aws_iam_policy_document.nrg_digital_api_sns_access.json
    NRG_Digital_API_SES_Access            = data.aws_iam_policy_document.nrg_digital_api_ses_access.json
    NRG_Digital_API_StateMachine_Access   = data.aws_iam_policy_document.nrg_digital_api_statemachine_execution_access.json
    NRG_Digital_API_CloudWatch_Access     = data.aws_iam_policy_document.nrg_digital_api_cloudwatch_logs_access.json
    NRG_Digital_API_Iam_Access            = data.aws_iam_policy_document.nrg_digital_api_iam_access.json
  }
}

####################
# Invoke Module to create Digital API OE Lambda Deploy Role
####################
module "digital_api_oe_lambda_deploy_role" {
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
    NRG_Digital_API_APIGateway_Access     = data.aws_iam_policy_document.oe_api_gateway_access.json
    NRG_Digital_API_Iam_Access            = data.aws_iam_policy_document.nrg_digital_api_iam_access.json
    NRG_Digital_API_Lambda_Access         = data.aws_iam_policy_document.nrg_digital_api_lambda_execution_access.json
    NRG_Digital_API_ParameterStore_Access = data.aws_iam_policy_document.nrg_digital_api_parameter_store_access.json
  }
}

####################
# Invoke Module to create Digital API OE ECS Execution Role
####################
module "nrg_spec_svc_ecs_task_execution_role" {
  source           = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  role_name        = "${local.company}-${local.brand}-${local.project}-ecs-task-execution-role-${local.environment}"
  role_description = "NRG Spec Services ECS Task execution Role"

  trusted_arns = [
    "ecs-tasks.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonECSTaskExecutionRolePolicy"]
  inline_policies = {
    NRG_Digital_API_ParameterStore_Access = data.aws_iam_policy_document.nrg_digital_api_parameter_store_access.json
    NRG_Digital_API_SecretsManager_Access = data.aws_iam_policy_document.nrg_digital_api_secrets_manager_access.json
    NRG_Digital_DynamoDB_Access = data.aws_iam_policy_document.oe_dynamodb_access.json
  }
}

####################
# Create IAM Policy Document for NRG paybank prelive Ops Bucket to allow access from lambda_at_edge_execution_role  
####################

module "lambda_at_edge_execution_role_prelive" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"

  role_name        = "svc-${local.company}-${local.brand}-lambda-at-edge-execution-role-${local.environment}"
  role_description = "NRG paybank Lambda@Edge Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]

  policy_type = local.policy_type
  inline_policies = {
    LAE_CloudWatch_Logs_Access        = data.aws_iam_policy_document.lae_cloudwatch_logs_access_policy_doc.json
    LAE_S3_Access                     = data.aws_iam_policy_document.lae_s3_access_policy_doc.json
  }
}


####################
# Invoke Module to create GCP Lambda role
####################
module "digital_api_gcp_recaptcha_lambda_execution_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-nrg-digital-api-gcp-recaptcha-lambda-execution-role-${local.environment}"
  role_description = "${local.app_display_name} GCP reCAPTCHA lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "secretsmanager.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_Digital_API_Lambda_Execution_Access     = data.aws_iam_policy_document.nrg_gcp_recaptcha_lambda_execution_access.json
  }
}

####################
# Invoke Module to create CloudWatch AIOps Investigation Role
####################
module "nrg_aiops_investigation_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-nrg-aiops-investigation-role-${local.environment}"
  role_description = "NRG CloudWatch AI Ops Investigation Role"

  trusted_arns = [
    "aiops.amazonaws.com"
  ]

  policy_type = local.policy_type

  managed_policy_names = [
    "AIOpsAssistantPolicy",
    "AIOpsAssistantIncidentReportPolicy",
    "AmazonRDSPerformanceInsightsFullAccess"
  ]
}