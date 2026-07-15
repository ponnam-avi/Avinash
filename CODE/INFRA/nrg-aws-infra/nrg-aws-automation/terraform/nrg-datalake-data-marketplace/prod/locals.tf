locals {
  aws_account_id = {
    nrg_datalake_prod = "558224281434"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Web-AWS-Data-Marketplace"
    OWCostCenter          = "177501"
    OWCompanyCode         = "121"
    OWRegion              = local.aws_region
    OWEnvironment         = local.environment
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
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.ccoe_mandatory_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  root_domain = "nrgdigitalawscloud.com"
  zone_prefix = replace(local.account, "_", "-")

  environment        = "prod"
  api_gw_domain_name = "${local.project}-api"
  api_gw_custom_domain_name = "api.mktpl.nrg.com"
  data_mktpl_public_domain = [ "mktpl.nrg.com" ]


  company = "nrg"
  brand   = "nrg"
  project = "data-mktpl"
  account = "nrg_datalake_prod"

  nrg_network_cidr = "10.0.0.0/8"

  # Email used for SES Sender Identity
  data_access_request_email = "datagovernance@nrg.com"

  elastic_search = {
    instance_type                                            = "t3.medium.elasticsearch"
    automated_snapshot_start_hour                            = "23"
    elasticsearch_version                                    = "7.10"
    availability_zone_count                                  = 2
    advanced_security_options_enabled                        = true
    advanced_security_options_internal_user_database_enabled = true
    node_to_node_encryption_enabled                          = true
    encrypt_at_rest_enabled                                  = true
    logging = {
      index       = true
      search      = true
      application = false
      audit       = false
    }
  }

  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

# Map of external SSL certificates used to import into ACM to create certs
  external_ssl_certs = {
    data_marketplace_mktpl_nrg_com_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_private_key.secret_string)
    },
    api_nrg_com = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_private_key.secret_string)
    }
  }


  # Settings used to define custom IAM policies for application specific service accounts
  environment_account_managed_policies = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole",
    "AWSXRayDaemonWriteAccess"
  ]

  # Used in Cross-Account-Role module
  policy_type = "Service"

  api_gateway_actions = [
    "apigateway:*"
  ]

  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:PutLogEvents",
    "logs:DescribeLogStreams"
  ]

  cloudwatch_write_actions = [
    "cloudwatch:PutMetricData"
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
    "dynamodb:DeleteItem",
    "dynamodb:PutItem"
  ]

  dynamodb_manage_actions = [
    "dynamodb:TagResource",
    "dynamodb:UntagResource",
    "dynamodb:UpdateItem",
    "dynamodb:UpdateTable"
  ]

  elasticsearch_http_actions = [
    "es:HTTP*"
  ]

  elastic_container_registry_read_actions = [
      "ecr:GetAuthorizationToken",
      "ecr:BatchCheckLayerAvailability",
      "ecr:GetDownloadUrlForLayer",
      "ecr:BatchGetImage"
  ]

  lambda_actions = [
    "lambda:DeleteFunction",
    "lambda:InvokeFunction",
    "lambda:ListVersionsByFunction"
  ]

  sagemaker_endpoint_actions = [
    "sagemaker:InvokeEndpoint"
  ]
  
  s3_read_actions = [
    "s3:Get*"
  ]

  s3_list_bucket = [
    "s3:ListBucket"
  ]

  s3_write_actions = [
    "s3:DeleteObject*",
    "s3:PutObject*"
  ]

  ssm_read_actions = [
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:GetParametersByPath",
    "ssm:DescribeParameters"
  ]

  secrets_manager_read_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue",
    "secretsmanager:ListSecrets"
  ]

  secrets_manager_write_actions = [
    "secretsmanager:CreateSecret",
    "secretsmanager:DeleteSecret",
    "secretsmanager:PutSecretValue"
  ]

  ses_mail_actions = [
    "SES:SendEmail",
    "SES:SendRawEmail"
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
}
