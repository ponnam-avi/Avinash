locals {

  aws_account_id = {
    ee_prod = "256785994672"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Web-AWS-EE-Compareplans"
    OWCostCenter          = "177501"
    OWCompanyCode         = "121"
    OWRegion              = local.aws_region
    OWEnvironment         = local.environment
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    TerraformWorkspace = "${terraform.workspace}"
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

  environment               = "prod"
  api_gw_domain_name        = "compare-plans-api"
  api_gw_custom_domain_name = "api.everythingenergy.com"

  company = "nrg"
  brand   = "ee"
  project = "compareplans"

  account = "ee_prod"

  nrg_network_cidr = "10.0.0.0/8"

  # Athlon IPs for White Listing in WAF for Athlon FrontEnd to call APIs
  athlon_ip_whitelist = [
    "18.168.26.219/32"
  ]

  # DynamoDB table prefix used to build IAM policy
  dynamodb_table_prefix = "EverythingEnergy"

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

  iam_pass_role_actions = [
    "iam:PassRole"
  ]

  lambda_actions = [
    "lambda:InvokeFunction"
  ]

  s3_read_object_actions = [
    "s3:GetObject",
    "s3:GetObjectAcl",
    "s3:GetObjectLegalHold",
    "s3:GetObjectRetention",
    "s3:GetObjectTagging",
    "s3:GetObjectTorrent",
    "s3:GetObjectVersion",
    "s3:GetObjectVersionAcl",
    "s3:GetObjectVersionForReplication",
    "s3:GetObjectVersionTagging",
    "s3:GetObjectVersionTorrent",
    "s3:ListMultipartUploadParts"
  ]

  s3_write_object_actions = [
    "s3:AbortMultipartUpload",
    "s3:DeleteObject",
    "s3:DeleteObjectVersion",
    "s3:PutObject",
    "s3:PutObjectLegalHold",
    "s3:PutObjectRetention",
    "s3:ReplicateDelete",
    "s3:ReplicateObject",
    "s3:RestoreObject"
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

}
