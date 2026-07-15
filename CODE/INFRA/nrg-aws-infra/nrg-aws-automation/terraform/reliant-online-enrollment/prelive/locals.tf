locals {
  aws_account_id = {
    reliant_prelive = "906035210033"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Web-OE"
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

  domain              = "nrgdigitalawscloud.com"
  zone_prefix         = replace(local.account, "_", "-")
  oe_site_domain_name = "signup.${local.zone_prefix}.${local.domain}"
  oe_cf_site_domain_name = "signup-cf.${local.zone_prefix}.${local.domain}"
  shop_site_domain_name = "shop.${local.zone_prefix}.${local.domain}"
  site                = "reliant-oe"
  environment         = "prelive"
  api_gw_domain_name  = "${local.project}-api"
  api_oe_gw_domain_name  = "${local.project}-api-gw"

  external_sites = {
    signup = {
      domain_name = "prelive-signup.reliant.com"
    },
    shop = {
      domain_name = "prelive-shop.reliant.com"
    },
    api = {
      domain_name = "prelive-api.reliant.com"
    }
  }

  company = "nrg"
  brand   = "reliant"
  project = "oe"
  project_shop = "shop"
  account = "reliant_prelive"

  nrg_network_cidr = "10.0.0.0/8"

  # Email used for SES Sender Identity
  customer_service_email = "rcservice@reliant.com"

  s3_shop_reliant_ops_config_folder_prelive = "shop_reliant/prelive"
  s3_oe_reliant_ops_config_folder_prelive = "oe_reliant/prelive"
  s3_reliant_signup_ops_config_folder = "reliant/prelive/signup"
  s3_reliant_shop_ops_config_folder   = "reliant/prelive/shop"
    

  # Config values for OE KMS Key
  oe_kms = {
    key_usage                = "ENCRYPT_DECRYPT"
    customer_master_key_spec = "SYMMETRIC_DEFAULT"
    deletion_window_in_days  = 30
    is_enabled               = true
    enable_key_rotation      = true
  }

  # Settings used to define custom IAM policies for application specific service accounts
  environment_account_managed_policies = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole",
    "AWSXRayDaemonWriteAccess"
  ]

# Map of external SSL certificates used to import into ACM to create certs. These certs are stored in the nrg-shared-network AWS account.
  external_ssl_certs = {
    prelive_api_reliant_com_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_api_reliant_com_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_api_reliant_com_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_api_reliant_com_cert_private_key.secret_string)
    },
    prelive_signup_reliant_com_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_signup_reliant_com_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_signup_reliant_com_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_signup_reliant_com_cert_private_key.secret_string)
    }
  }
  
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

  iam_pass_role_actions = [
    "iam:PassRole"
  ]

  kms_full_access = [
    "kms:*"
  ]

  kms_actions = [
    "kms:Describe*",
    "kms:GenerateDataKey",
    "kms:Decrypt"
  ]

  lambda_actions = [
    "lambda:DeleteFunction",
    "lambda:InvokeFunction",
    "lambda:ListVersionsByFunction"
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

  ssm_read_actions = [
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:GetParametersByPath",
    "ssm:DescribeParameters"
  ]

  ses_mail_actions = [
    "SES:SendEmail",
    "SES:SendRawEmail"
  ]
}
