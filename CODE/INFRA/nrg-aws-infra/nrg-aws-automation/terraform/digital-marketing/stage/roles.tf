####################
# Invoke Module to create Digital Marketing Lambda Execution Role
####################
module "digital_marketing_lambda_execution_role" {
  source           = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  role_name        = "svc-${local.company}-${local.brand}-${local.project}-lambda-execution-role-${local.environment}"
  role_description = "Digital Marketing Lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]

  policy_type           = local.policy_type
  managed_policy_names  = local.environment_account_managed_policies

  inline_policies = {
     Digital_Marketing_CloudWatch_Access             = data.aws_iam_policy_document.digital_marketing_cloudwatch_log_access.json
     Digital_Marketing_SecretsManager_Access         = data.aws_iam_policy_document.digital_marketing_secrets_manager_access.json
     Digital_Marketing_CloudWatch_Logs_Access        = data.aws_iam_policy_document.digital_marketing_cloudwatch_logs_access.json
     Digital_Marketing_Lambda_CloudWatch_Logs_Access = data.aws_iam_policy_document.digital_marketing_lambda_cloudwatch_access.json
     Digital_Marketing_Lambda_Access                 = data.aws_iam_policy_document.digital_marketing_lambda_execution_access.json
   # Digital_Marketing_DynamoDB_Access               = data.aws_iam_policy_document.digital_marketing_dynamodb_access.json
     Digital_Marketing_ParameterStore_Access         = data.aws_iam_policy_document.digital_marketing_parameter_store_access.json
   # Digital_Marketing_SNS_Access                    = data.aws_iam_policy_document.digital_marketing_sns_access.json
   # Digital_Marketing_SQS_Access                    = data.aws_iam_policy_document.digital_marketing_sqs_access.json
  }
}

####################
# Invoke Module to create Lambda Deploy Role
####################
/* module "digital_marketing_lambda_deploy_role" {
  source           = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  role_name        = "svc-${local.company}-${local.brand}-${local.project}-lambda-deploy-role-${local.environment}"
  role_description = "Digital Marketing Lambda Deploy Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    Digital_marketing_IAMPassRole_Access       = data.aws_iam_policy_document.digital_marketing_iam_access.json
    Digital_marketing_Lambda_Access            = data.aws_iam_policy_document.digital_marketing_lambda_execution_access.json
  }
} */

####################
# Invoke Module to create Digital Marketing Lambda@Edge Execution Role
####################

module "lambda_at_edge_execution_role" {
  source           = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  role_name        = "svc-${local.company}-${local.project}-lambda-at-edge-execution-role-${local.environment}"
  role_description = "Digital Marketing Lambda@Edge Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]

  policy_type           = local.policy_type

  inline_policies = {
    LAE_CloudWatch_Logs_Access = data.aws_iam_policy_document.lae_cloudwatch_logs_access_policy_doc.json    
  }
}
####################
# Invoke Module to create ecs task execution_role role 
####################
module "digital_marketing_ecs_task_execution_role" {
  source           = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  role_name        = "${local.company}-${local.brand}-${local.project}-ecs-task-execution-role-${local.environment}"
  role_description = "Digital Marketing stage Account ECS Task execution Role"

  trusted_arns = [
    "ecs-tasks.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonECSTaskExecutionRolePolicy"]
  inline_policies = {
    Digital_marketing_SecretsManager_Access         = data.aws_iam_policy_document.digital_marketing_secrets_manager_access.json
    Digital_Marketing_ParameterStore_Access         = data.aws_iam_policy_document.digital_marketing_parameter_store_access.json
    Digital_marketing_Static_Assets_Bucket_Access   = data.aws_iam_policy_document.digital_marketing_static_assets_bucket_policy_doc.json
  }
}

####################
# Invoke Module to create Digital Marketing Application Role
####################
module "digital_marketing_rds_execution_role" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-${local.brand}-rds-execution-role-${local.environment}"
  role_description = "Digital Marketing stage Account RDS Execution Role"

  trusted_arns = [
    "rds.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    Digital_marketing_SecretsManager_Access   = data.aws_iam_policy_document.digital_marketing_secrets_manager_access.json
  }
}
