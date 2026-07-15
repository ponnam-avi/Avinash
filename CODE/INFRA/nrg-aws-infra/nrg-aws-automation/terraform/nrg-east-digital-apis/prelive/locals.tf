locals {
  aws_account_id = {
    nrg_east   = "093917372856"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

############################# Tagging Variables : Start ##########################################

  ccoe_mandatory_tags = {
    "nrg:BusinessApp"       = "Web-AWS-NRGEAST-DIGITAL-API"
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
  project     = "digital-api"
  environment = "prelive"
  account     = "nrg_east_prelive"
  website_config_index_suffix = "index.html"


  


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

  oe_common_tf_secrets = {
    "jwt_kms_key" : random_password.oe_jwt_value.result    
  }


  

  # Merge tag maps into common_tags used on all resources
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.ccoe_mandatory_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  ############################# Tagging Variables : End ##########################################

  root_domain        = "nrgdigitalawscloud.com"
  zone_prefix        = replace(local.account, "_", "-")
  paybank_domain_name = "paybank.${local.zone_prefix}.${local.root_domain}"
  
  nrg_network_cidr = "10.0.0.0/8"

  sam_bucket_oe_folder_path           = "nrg-east-digital-api/oe/"
  sam_bucket_oam_folder_path          = "nrg-east-digital-api/oam/"
  sam_bucket_digital_api_folder_path  = "nrg-east-digital-api/"
  auth_capture_bucket_folder_paths    = toset(["gmeeast"])

  public_api_gateways = toset(["oe-public-api", "partners-api"])
  private_api_gateways = toset(["oe-api", "oam-api"])
  nlb_domain_prefix = "api"
  //oe_private_api_gateway_name = "oe-private-api"

  app_display_name = "NRG East Digital API"
  
  private_zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_east_prelive_private_zone_id

  api_gw_vpc_endpoint_subnet_ids = data.terraform_remote_state.nrg_infrastructure_workspace.outputs.vpcendpoint_subnets
  api_gw_vpc_endpoint_network_interface_ids = data.terraform_remote_state.nrg_east_mynrgapp_workspace.outputs.api_gw_vpc_endpoint_network_interface_ids
  api_gw_vpc_endpoint_id = data.terraform_remote_state.nrg_east_mynrgapp_workspace.outputs.api_gw_vpc_endpoint_id
# Used in Cross-Account-Role module
  policy_type = "Service"

  # Settings used to define custom IAM policies for application specific service accounts
  environment_account_managed_policies = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole",
    "AWSXRayDaemonWriteAccess"
  ]

  api_gateway_actions = [
    "apigateway:*"
  ]
  
  iam_pass_role_actions = [
    "iam:PassRole"
  ]

  lambda_actions = [
    "lambda:DeleteFunction",
    "lambda:InvokeFunction",
    "lambda:ListVersionsByFunction"
  ]

  ssm_read_actions = [
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:GetParametersByPath",
    "ssm:DescribeParameters"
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

  secrets_manager_list_all_actions = [
    "secretsmanager:ListSecrets"
  ]

  secrets_manager_retrieve_project_secret_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue"
  ]

  cloudwatch_log_write_actions = [
    "logs:CreateLogDelivery",
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:GetLogDelivery",
    "logs:UpdateLogDelivery",
    "logs:DeleteLogDelivery",
    "logs:ListLogDeliveries",
    "logs:PutLogEvents",
    "logs:PutResourcePolicy",
    "logs:DescribeResourcePolicies",
    "logs:DescribeLogGroups",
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

    dynamodb_manage_items_actions = [
    "dynamodb:DeleteItem"
  ]

  ses_mail_actions = [
    "SES:SendEmail",
    "SES:SendRawEmail"
  ]

  ses_actions = [
    "SES:SendTemplatedEmail"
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

}

