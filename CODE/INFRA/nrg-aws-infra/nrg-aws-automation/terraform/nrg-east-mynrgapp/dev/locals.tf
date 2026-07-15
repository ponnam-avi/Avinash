locals {
  aws_account_id = {
    nrg_east = "993641892324"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }
  
  ############################# Tagging Variables : Start ##########################################

  ccoe_mandatory_tags = {
    "nrg:BusinessApp"       = "Web-AWS-NRGEAST-MYNRGAPP"
    "nrg:CostCenter"        = "177501"
    "nrg:CompanyCode"       = "0121"
    "nrg:Region"            = local.aws_region
    "nrg:Environment"       = local.environment
    "nrg:DataPriority"      = "private"
  }
 
  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    "nrg:TerraformWorkspace" = terraform.workspace
 
}

  company     = "nrg"
  brand       = "east"
  project     = "mynrgapp"
  environment = "dev"
  account     = "nrg_east_dev"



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

  # sam bucket artifacts folder
  sam_bucket_east_mynrgapp_folder_path = "mynrgapp/"
  s3_east_mynrgapp_ops_config_folder   = "mynrgapp/dev/"
  s3_ses_email_templates_folder        = "email_templates/"
  s3_usage_data_folder                 = "usage_data/"
  s3_registration_requests_folder      = "registration_requests/"
  s3_usage_billcycle_folder            = "usage_billcycle/"
  ############################# Tagging Variables : End ##########################################

  root_domain = "nrgdigitalawscloud.com"
  zone_prefix = replace(local.account, "_", "-")

  nrg_network_cidr = "10.0.0.0/8"

  public_api_gateways = toset(["mynrgapp-api"])

  # ner_cognito_user_pools = toset(["green_mountain_energy", "nrg_residential"])  

  greenmountain_email_address = "smalvi1@nrg.com"
  picknrg_email_address = "smalvi1@nrg.com"
  
  nrg_east_cognito_messaging_config = {
      green_mountain_energy = {
        account_recovery_mechanisms = [ { name = "verified_email", priority = 1 } ]
        name = "green_mountain_energy"
        email_sending_account = "DEVELOPER"
        email_reply_to_address = local.greenmountain_email_address
        email_from_address = local.greenmountain_email_address
        source_arn_name = "arn:aws:ses:${local.aws_region}:${local.aws_account_id.nrg_east}:identity/${local.greenmountain_email_address}"
        explicit_auth_flows  = ["ALLOW_CUSTOM_AUTH","ALLOW_USER_PASSWORD_AUTH","ALLOW_REFRESH_TOKEN_AUTH","ALLOW_USER_SRP_AUTH"]
      }
      nrg_residential = {
        account_recovery_mechanisms = [ { name = "verified_email", priority = 1 } ]
        name = "nrg_residential"
        email_sending_account = "DEVELOPER"
        email_reply_to_address = local.picknrg_email_address
        email_from_address = local.picknrg_email_address
        source_arn_name = "arn:aws:ses:${local.aws_region}:${local.aws_account_id.nrg_east}:identity/${local.picknrg_email_address}"
      }
    }

  private_zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_east_dev_private_zone_id

  # Mynrgapp Cross Account Role resource statement - needed for cross-account SQS access
  ner_cross_account_role     = "arn:aws:iam::709159888633:role/awu1-iam-qa-digital-cross-account-role-001"
  ner_cross_account_ec2_role = "arn:aws:iam::709159888633:role/awu1-iam-qa-epweb-app-ec2-role-001"

  # Used in Cross-Account-Role module
  policy_type = "Service"

  # Settings used to define custom IAM policies for application specific service accounts
  environment_account_managed_policies = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole",
    "AWSXRayDaemonWriteAccess"
  ]

  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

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

  ses_actions = [
    "SES:SendTemplatedEmail"
  ]

  iam_pass_role_actions = [
    "iam:PassRole"
  ]

  secrets_manager_read_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue",
    "secretsmanager:ListSecrets"
  ]

  secrets_manager_list_all_actions = [
    "secretsmanager:ListSecrets"
  ]

  secrets_manager_retrieve_project_secret_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue"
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

  sns_topic_actions = [
    "sns:ListSubscriptionsByTopic",
    "sns:Subscribe",
    "sns:Publish"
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

  s3_put_actions = [    
    "s3:PutObject*"
  ]

  api_gateway_actions = [
    "apigateway:*"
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
    "dynamodb:PutItem",
    "dynamodb:DeleteItem"
  ]
 
  dynamodb_manage_actions = [
    "dynamodb:TagResource",
    "dynamodb:UntagResource",
    "dynamodb:UpdateItem",
    "dynamodb:UpdateTable"
  ]

  cognito_read_actions = [
    "cognito-idp:ListUserPoolClients",
    "cognito-idp:ListUsers",
    "cognito-idp:AdminGetUser",
    "cognito-idp:Describe*"
 
  ]

  cognito_list_actions = [
    "cognito-idp:ListUserPools",
  ]
 
  cognito_write_actions = [
    "cognito-idp:AdminDeleteUserAttributes",
    "cognito-idp:AdminCreateUser",
    "cognito-idp:AdminDeleteUser",
    "cognito-idp:AdminSetUserPassword",
    "cognito-idp:AdminUpdateUserAttributes"
  ]

  cognito_import_job_actions = [
    "cognito-idp:CreateUserImportJob"
  ]

  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:PutLogEvents",
    "logs:DescribeLogStreams"
  ]
 

  # Cognito lambda trigger configurations
  cognito-lambda-trigger-config = {
    is_cognito_trigger_enabled   = true
    pre_sign_up_function         = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nrg_east}:function:NrgEastCognitoPreSignup"
    custom_message_function      = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nrg_east}:function:NrgEastCognitoCustomMessage"
  }
    
                                  
                                  
}
