locals {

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

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "NEI-WEB-Simplysmart"
    OWCostCenter          = "177501"
    OWCompanyCode         = "800"
    OWRegion              = local.aws_region
    OWEnvironment         = local.environment
  }

  # Placeholder for future tags
  audit_tags = {
    Compliance = "N/A"
  }

  # Merge tag maps into common_tags used on all resources
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.ccoe_mandatory_tags)
  tags        = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.ccoe_mandatory_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  aws_region = "us-east-1"

  aws_account_id = {
    nei_stage = "630148108362"
  }

  domain             = "simplysmart.co"
  domain_name        = "stg.simplysmart.co"
  site               = "nei-simplysmart"
  environment        = "stage"
  api_gw_domain_name = "stg-simplysmart-api.simplysmart.co"

  company = "nrg"
  brand   = "nei"
  project = "simplysmart"
  account = "nei_stage"

  nrg_network_cidr = "10.0.0.0/8"

  customer_care_email = "customercare@simplysmart.co"

  s3_bucket_prefix = "${local.company}-${local.brand}"

  # Urjanet s3 File Transfer Integration
  # This is set on the s3 bucket polcy of the Urjanet s3 bucket used for file transfer
  urjanet_iam_role = "arn:aws:iam::291789168161:role/urjanet-platform"

  nrg_public_ips = [
    "158.81.128.0/24",
    "158.81.150.0/24",
    "158.81.152.0/24",
    "158.81.153.0/24",
    "158.81.192.0/23",
    "158.81.200.0/23",
    "158.81.208.0/23",
    "158.81.210.0/23"
  ]

  # Config values for Web Load balanced auto-scaled group
  web_autoscale_config = {
    web_tier_ami          = "ami-082c72c02fa8e54dc"
    instance_type         = "t2.micro"
    keypair_name          = "nei-stage-app"
    root_volume_size      = 8
    encrypt_ebs           = true
    detailed_monitoring   = true
    asg_health_check_type = "EC2"
    subnet_us_east_1a     = "subnet-0762caecec360428c"
    subnet_us_east_1b     = "subnet-02137ec85096d8868"
    subnet_us_east_1c     = "subnet-09acae5c25645ff1a"
    subnet_us_east_1d     = "subnet-09206ef353b8b5f03"
    web1_ip_az1           = "10.124.96.4"
    web2_ip_az2           = "10.124.100.4"
    web3_ip_az3           = "10.124.104.4"
    web4_ip_az4           = "10.124.108.4"
  }

  resolved_web_tier_ami_owners = compact(concat(["self", "amazon", "aws-marketplace", "microsoft"], [local.aws_account_id.nei_stage]))

  rds_cluster = {
    engine                  = "aurora-mysql"
    engine_version          = "5.7.mysql_aurora.2.11.2"
    backup_retention_period = 5
    preferred_backup_window = "02:00-04:00"
    family                  = "aurora-mysql5.7"
    instance_class          = "db.t2.small"
    instance_count          = 2
    availability_zone_count = 3
    skip_final_snapshot     = true
    storage_encrypted       = true
    logs_to_send_cloudwatch = ["audit", "error", "general"]
  }

  rds_proxy = {
    debug_logging       = false
    engine_family       = "MYSQL"
    idle_client_timeout = 1800
    require_tls         = true
    connection_pool_config = {
      connection_borrow_timeout    = 120
      init_query                   = ""
      max_connections_percent      = 100
      max_idle_connections_percent = 100
      session_pinning_filters      = []
    }
  }

  # This is the inital db master username/password added to Secrets Manager
  rds_cluster_master_db_credentials = {
    "username" : "${local.project}_master"
    "password" : "${random_password.db_password.result}"
  }

  # Get db master username/password from Secrets Manager to reference in cluster setup
  secret_manager_master_db_credentials = jsondecode(
    aws_secretsmanager_secret_version.simplysmart_db_creds_secret_version.secret_string
  )

  # Placeholder to set global DB cluster parameters
  rds_cluster_parameters = [
    {
      name         = "server_audit_logging",
      value        = 1,
      apply_method = "immediate"
    }
  ]

  rds_db_parameters = [
    {
      name         = "max_connections",
      value        = "100",
      apply_method = "immediate"
    },
    {
      name         = "general_log",
      value        = 1,
      apply_method = "immediate"
    }
  ]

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

  lambda_actions = [
    "lambda:InvokeFunction"
  ]

  sns_topic_actions = [
    "sns:ListSubscriptionsByTopic",
    "sns:Subscribe",
    "sns:Publish"
  ]

  ses_mail_actions = [
    "SES:SendEmail",
    "SES:SendRawEmail"
  ]
}
