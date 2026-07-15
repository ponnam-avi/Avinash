locals {
  aws_account_id = {
    homeprotection_stage = "729259867350"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Home-Protection-Digital-Tools"
    OWCostCenter          = "275540"
    OWCompanyCode         = "1315"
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

  company     = "nrg"
  brand       = "nrgp"
  project     = "hpwl"
  environment = "stage"
  account     = "homeprotection_stage"

  root_domain        = "nrgdigitalawscloud.com"
  zone_prefix        = replace(local.account, "_", "-")
  api_gw_domain_name = "nrgp-hpwl-api"
  api_gw_stage_name  = "api"

  # ElastiCache instance for a temporary short-lived customer data
  customer_cache_instance = {
    engine             = "redis"
    version            = "6.x"
    node_count         = 1
    node_type          = "cache.t2.medium"
    port               = 6379
    parameter_group    = "default.redis6.x"
    maintenance_window = "Sun:02:00-Sun:04:00"
  }

  cognito_password_policy = {
    require_lowercase                = false,
    require_numbers                  = false,
    require_symbols                  = false,
    require_uppercase                = false,
    temporary_password_validity_days = 7
  }

  cognito_auth_flows = [
    "ALLOW_CUSTOM_AUTH",
    "ALLOW_USER_PASSWORD_AUTH",
    "ALLOW_USER_SRP_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH"
  ]

  customer_care_email = "Services_IT_Digital_Tools@nrg.com"

  nrg_network_cidr = "10.0.0.0/8"
  f5_asia_ranges   = [
    "103.135.56.0/25",
    "103.135.57.0/25",
    "103.135.56.128/25",
    "103.135.59.0/25",
    "103.135.58.128/25",
    "103.135.58.0/25",
    "159.60.189.0/24",
    "159.60.166.0/24",
    "159.60.164.0/24",
    "159.60.170.0/24",
    "159.60.172.0/24",
    "159.60.191.0/24",
    "159.60.184.0/24",
    "159.60.186.0/24"
  ]
  azure_ranges     = [
    "20.10.234.146/32",
    "20.10.234.176/32",
    "52.251.6.128/32",
    "52.251.6.129/32",
    "52.185.71.136/32",
    "52.185.71.137/32"
  ]

  s3_bucket_prefix = "${local.company}-${local.brand}"

  # Used in Cross-Account-Role module
  policy_type = "Service"

  environment_account_managed_policies_lambda = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole"
  ]

  api_gateway_actions = [
    "apigateway:*"
  ]

  api_cognito_actions = [
    "cognito:*"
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

  cloudwatch_log_write_actions = [
    "logs:CreateLogStream",
    "logs:PutLogEvents",
    "logs:DescribeLogGroups",
    "logs:DescribeLogStreams"
  ]

  cognito_admin_actions = [
    "cognito-idp:AdminCreateUser",
    "cognito-idp:AdminUpdateUserAttributes",
    "cognito-idp:AdminEnableUser",
    "cognito-idp:AdminDisableUser",
    "cognito-idp:AdminSetUserPassword",
    "cognito-idp:AdminResetUserPassword",
    "cognito-idp:AdminInitiateAuth",
    "cognito-idp:AdminRespondToAuthChallenge",
    "cognito-idp:AdminGetUser",
    "cognito-idp:ListUsers"
  ]

  ses_actions = [
    "ses:SendEmail"
  ]
}
