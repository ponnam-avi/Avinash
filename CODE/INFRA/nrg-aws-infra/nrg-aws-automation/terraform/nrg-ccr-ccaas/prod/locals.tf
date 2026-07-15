locals {
  aws_account_id = {
    nrg_ccr_prod   = "816353946394"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  company = "nrg"
  brand   = "nrg"
  project = "ccaas"
  environment = "prod"
  account = "nrg_ccr_prod"

  ############################# Tagging Variables : Start ##########################################

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Web-AWS-CCR-CCAAS"
    OWCostCenter          = "177501"
    OWCompanyCode         = "7003"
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

  ############################# Tagging Variables : End ##########################################

  root_domain        = "nrgdigitalawscloud.com"
  zone_prefix        = replace(local.account, "_", "-")
  api_gw_domain_name = "${local.project}-api"
  
  nrg_network_cidr = "10.0.0.0/8"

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

  secrets_manager_read_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue",
    "secretsmanager:ListSecrets"
  ]

  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:PutLogEvents",
    "logs:DescribeLogStreams"
  ]  

}
