locals {

  aws_region = "us-east-1"

  aws_account_id = {
    nrg_dev = "637526694717"
  }

 # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awu1"
	cloud_provider = "aw"
  }

   # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "NRG-WeeklySummaryEmail"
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
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  root_domain = "nrgdigitalawscloud.com"
  zone_prefix = replace(local.account, "_", "-")


  environment        = "dev"
  api_gw_domain_name = "onlinecharts"

  company = "nrg"
  brand   = "nrg"
  project = "wse"
  account = "nrg_dev"

  nrg_network_cidr = "10.0.0.0/8"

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

  lambda_actions = [
    "lambda:InvokeFunction"
  ]

}
