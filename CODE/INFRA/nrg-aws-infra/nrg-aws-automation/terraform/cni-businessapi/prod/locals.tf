locals {
  aws_account_id = {
    cni_prod            = "093770558507"
    nrg_shared_network  = "957172867324"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awu1"
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    TerraformWorkspace = terraform.workspace
  }

  project_tags = {
    Application = "${local.brand}-${local.project}"
    Environment = title(local.environment)
    Account     = replace(local.account, "_", "-")
    ManagedBy   = "Terraform"
    ADOProject  = "Cloud Architecture Platform"
    Repository  = "nrg-aws-infra"
  }

  # Placeholder for future tags
  audit_tags = {
    Compliance = "N/A"
  }

  # Merge tag maps into common_tags used on all resources
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  root_domain = "nrgdigitalawscloud.com"
  root_nrg_domain = "nrg.com"

  zone_prefix = replace(local.account, "_", "-")
  zone_nrg_prefix = "businessdigital"

  environment        = "prod"
  api_gw_domain_name = "api"
  
  company = "nrg"
  brand   = "cni"
  project = "business-api"
  account = "cni_prod"

  nrg_network_cidr = "10.0.0.0/8"
  azure_public_cidr = ["20.10.234.146/32", "20.10.234.176/32"]

  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

  # DynamoDB table prefix used to build IAM policy
  dynamodb_table_prefix = "BusinessAPI"
  enrollment_dynamodb_table_prefix = "Enrollment_"

  # Enrollment API variables
  account_name        = "cni-prod"
  enrollapi_project   = "enroll"
  enrollment_api_name = "energy-signup"
  stage_name   = "api"

  # Myaccount API  variables
  myaccountapi_project = "myaccount"
  myaccount_api_name   = "manage-myaccount-api"

  # Setting passsword policy to false and letting application validation manage password requirements
  cognito_password_policy = {
    require_lowercase                = false,
    require_numbers                  = false,
    require_symbols                  = false,
    require_uppercase                = false,
    temporary_password_validity_days = 7,
  }

  cognito_auth_flows = [
    "ALLOW_CUSTOM_AUTH",
    "ALLOW_USER_PASSWORD_AUTH",
    "ALLOW_USER_SRP_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH"
  ]

  # Settings used to define custom IAM policies for application specific service accounts

  # Used in Cross-Account-Role module
  policy_type = "Service"

  environment_account_managed_policies_lambda = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole"
  ]

  api_gateway_actions = [
    "apigateway:*"
  ]

  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:PutLogEvents",
    "logs:DescribeLogStreams"
  ]

  dynamodb_read_actions = [
    "dynamodb:BatchGetItem",
    "dynamodb:Describe*",
    "dynamodb:List*",
    "dynamodb:GetItem",
    "dynamodb:Query",
    "dynamodb:Scan"
  ]

  dynamodb_write_actions = [
    "dynamodb:BatchWriteItem",
    "dynamodb:CreateGlobalTable",
    "dynamodb:CreateTable",
    "dynamodb:DeleteTable",
    "dynamodb:PutItem"
  ]

  dynamodb_manage_actions = [
    "dynamodb:TagResource",
    "dynamodb:UntagResource",
    "dynamodb:UpdateItem",
    "dynamodb:UpdateTable"
  ]

  lambda_actions = [
    "lambda:InvokeFunction"
  ]

  secrets_manager_read_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue",
    "secretsmanager:ListSecrets"
  ]

  ses_mail_actions = [
    "SES:SendEmail",
    "SES:SendRawEmail"
  ]

  ssm_read_actions = [
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:GetParametersByPath",
    "ssm:DescribeParameters"
  ]

  sns_topic_actions = [
    "sns:ListSubscriptionsByTopic",
    "sns:Subscribe",
    "sns:Publish"
  ]

  sqs_message_actions = [
    "sqs:ChangeMessageVisibility",
    "sqs:ChangeMessageVisibilityBatch",
    "sqs:DeleteMessage",
    "sqs:DeleteMessageBatch",
    "sqs:GetQueueAttributes",
    "sqs:ReceiveMessage",
    "sqs:SendMessage"
  ]

  s3_list_bucket = [
    "s3:ListBucket"
  ]

  s3_read_actions = [
    "s3:Get*",
    "s3:List*"
  ]

  s3_write_actions = [
    "s3:Put*",
    "s3:Restore"
  ]

}
