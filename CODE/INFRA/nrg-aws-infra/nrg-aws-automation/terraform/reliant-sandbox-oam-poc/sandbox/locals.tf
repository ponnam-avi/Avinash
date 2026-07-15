locals {
  aws_account_id = {
    reliant_sandbox = "750089980934"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Reliant OAM"
    OWCostCenter          = "177501"
    OWCompanyCode         = "121"
    OWRegion              = local.aws_region
    OWEnvironment         = local.environment
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    TerraformWorkspace = terraform.workspace
  }

  company     = "nrg"
  brand       = "reliant"
  account     = "reliant_sandbox"
  environment = "sandbox"
  app_display_name = "RELIANT-OAM"

  project_tags = {
    Application = "${local.brand}"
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
  common_name_prefix = "${local.company}-${local.brand}-${local.environment}"

  root_domain = "nrgdigitalawscloud.com"
  zone_prefix = replace(local.account, "_", "-")
  
  public_api_gateways = toset(["sb-test-api"])
  test_app1_site_domain_name = "sb-test-app1.${local.zone_prefix}.${local.root_domain}"
  test_app2_site_domain_name = "sb-test-app2.${local.zone_prefix}.${local.root_domain}"
  test_app3_site_domain_name = "sb-test-app3.${local.zone_prefix}.${local.root_domain}"
  test_app4_site_domain_name = "sb-test-app4.${local.zone_prefix}.${local.root_domain}"

  s3_sandbox_app1_ops_config_folder  = "reliant/sandbox/test-app1"
  s3_sandbox_app2_ops_config_folder  = "reliant/sandbox/test-app2"
  s3_sandbox_app3_ops_config_folder  = "reliant/sandbox/test-app3"
  s3_sandbox_app4_ops_config_folder  = "reliant/sandbox/test-app4"

  # Used in Cross-Account-Role module
  policy_type = "Service"

  # Cognito messaging configs
  reliant_oam_cognito_messaging_config = {
    cognito_from_email                 = "smalvi1@nrg.com" // 
    reply_to_email_address             = "smalvi1@nrg.com" // 
    cognito_email_verification_subject = "Reliant OAM - Online Account - Verification Code"
    cognito_email_verification_message = file("${path.module}/templates/email/reliant_oam_email_verification_message.html.tpl")
    cognito_email_invitation_subject   = "Reliant OAM - Online Account Update"
    cognito_email_invitation_message   = file("${path.module}/templates/email/reliant_oam_email_invitation_message.html.tpl")
    cognito_sms_invitation_message     = "Your username is {username} and temporary password is {####}"
    # Set this to false the very first time you run TF when the lambda does not exist
    is_cognito_trigger_enabled   = false
    user_migration_function      = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:function:CognitoTriggerRouter"
    post_authentication_function = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:function:CognitoTriggerRouter"
   }

   reliant_oam_poc1_cognito_messaging_config = {
    cognito_from_email                 = "smalvi1@nrg.com" // 
    reply_to_email_address             = "smalvi1@nrg.com" // 
    cognito_email_verification_subject = "Reliant OAM - Online Account - Verification Code"
    cognito_email_verification_message = file("${path.module}/templates/email/reliant_oam_email_verification_message.html.tpl")
    cognito_email_invitation_subject   = "Reliant OAM - Online Account Update"
    cognito_email_invitation_message   = file("${path.module}/templates/email/reliant_oam_email_invitation_message.html.tpl")
    cognito_sms_invitation_message     = "Your username is {username} and temporary password is {####}"
    # Set this to false the very first time you run TF when the lambda does not exist
    is_cognito_trigger_enabled   = false
    user_migration_function      = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:function:CognitoTriggerRouter"
    post_authentication_function = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:function:CognitoTriggerRouter"
   }

   reliant_oam_poc2_cognito_messaging_config = {
    cognito_from_email                 = "smalvi1@nrg.com" // 
    reply_to_email_address             = "smalvi1@nrg.com" // 
    cognito_email_verification_subject = "Reliant OAM - Online Account - Verification Code"
    cognito_email_verification_message = file("${path.module}/templates/email/reliant_oam_email_verification_message.html.tpl")
    cognito_email_invitation_subject   = "Reliant OAM - Online Account Update"
    cognito_email_invitation_message   = file("${path.module}/templates/email/reliant_oam_email_invitation_message.html.tpl")
    cognito_sms_invitation_message     = "Your username is {username} and temporary password is {####}"
    # Set this to false the very first time you run TF when the lambda does not exist
    is_cognito_trigger_enabled   = false
    user_migration_function      = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:function:CognitoTriggerRouter"
    post_authentication_function = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:function:CognitoTriggerRouter"
   }

  environment_account_managed_policies = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole",
    "AWSXRayDaemonWriteAccess"
  ]

 s3_list_bucket_actions = [
    "s3:GetBucketLocation",
    "s3:ListBucket",
    "s3:ListBucketMultipartUploads"
  ]

  s3_aws_datasync_actions = [
    "s3:AbortMultipartUpload",
    "s3:DeleteObject",
    "s3:GetObject",
    "s3:ListMultipartUploadParts",
    "s3:PutObject",
    "s3:GetObjectTagging",
    "s3:PutObjectTagging"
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

  ssm_read_actions = [
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:GetParametersByPath",
    "ssm:DescribeParameters"
  ]

  lambda_actions = [
    "lambda:DeleteFunction",
    "lambda:InvokeFunction",
    "lambda:ListVersionsByFunction"
  ]
  
  cognito_read_actions = [
    "cognito-idp:ListUserPools",
    "cognito-idp:ListUserPoolClients",
    "cognito-idp:ListUsers",
    "cognito-idp:AdminGetUser",
    "cognito-idp:Describe*"

  ]

  cognito_write_actions = [
    "cognito-idp:AdminDeleteUserAttributes",
    "cognito-idp:AdminCreateUser",
    "cognito-idp:AdminDeleteUser",
    "cognito-idp:AdminSetUserPassword",
    "cognito-idp:AdminUpdateUserAttributes"
  ]

  ses_actions = [
    "SES:SendTemplatedEmail",
    "SES:GetTemplate"
  ]

  ses_mail_actions = [
    "SES:SendEmail",
    "SES:SendRawEmail"
  ]

  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:PutLogEvents",
    "logs:DescribeLogStreams"
  ]



}


