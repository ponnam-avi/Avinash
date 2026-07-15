locals {
  aws_account_id = {
    de = "262262043861"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Web-AWS-DE"
    OWCostCenter          = "177501"
    OWCompanyCode         = "0315"
    OWRegion              = local.aws_region
    OWEnvironment         = local.environment
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    TerraformWorkspace = terraform.workspace
  }

  company          = "nrg"
  brand            = "de"
  account          = "de_stage"
  environment      = "stage"
  app_display_name = "DE"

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

  datalake_iam_role_arn = "arn:aws:iam::330491591159:role/svc-nrg-datalake-eda-gcp-databricks-access-iam-role-stage"

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.environment}"

  root_domain          = "nrgdigitalawscloud.com"
  external_root_domain = "directenergy.com"
  zone_prefix          = replace(local.account, "_", "-")
  nrg_network_cidr = "10.0.0.0/8"

  oe_api_gw_domain_name   = "oe-api"
  shop_site_domain_name   = "shop.${local.zone_prefix}.${local.root_domain}"
  shop2_site_domain_name   = "shop2.${local.zone_prefix}.${local.root_domain}"
  signup_site_domain_name = "signup.${local.zone_prefix}.${local.root_domain}"
  signup2_site_domain_name = "signup2.${local.zone_prefix}.${local.root_domain}"

  shop_site_external_domain_name = "stg-shop.${local.external_root_domain}"
  shop2_site_external_domain_name = "stg2-shop.${local.external_root_domain}"

  oam_api_gw_domain_name   = "oam-api"
  oam_site_domain_name     = "oam.${local.zone_prefix}.${local.root_domain}"
  account_site_domain_name = "account.${local.zone_prefix}.${local.root_domain}"
  account2_site_domain_name = "account2.${local.zone_prefix}.${local.root_domain}"

  sns_topics = toset(["oam-ops-alerts"])

  s3_de_shop_ops_config_folder        = "de/stage/shop"
  s3_de_shop_tx_ops_config_folder     = "de/stage/shop/tx"
  s3_de_shop_usn_ops_config_folder    = "de/stage/shop/usn"
  s3_de_shop2_ops_config_folder       = "de/stage/shop2"
  s3_de_shop2_tx_ops_config_folder    = "de/stage/shop2/tx"
  s3_de_shop2_usn_ops_config_folder   = "de/stage/shop2/usn"
  s3_de_signup_ops_config_folder      = "de/stage/signup"
  s3_de_signup_tx_ops_config_folder   = "de/stage/signup/tx"
  s3_de_signup_usn_ops_config_folder  = "de/stage/signup/usn"
  s3_de_signup2_ops_config_folder     = "de/stage/signup2"
  s3_de_signup2_tx_ops_config_folder  = "de/stage/signup2/tx"
  s3_de_signup2_usn_ops_config_folder = "de/stage/signup2/usn"
  s3_de_oam_ops_config_folder         = "de/stage/oam"
  s3_de_account_ops_config_folder     = "de/stage/account"
  s3_de_account2_ops_config_folder    = "de/stage/account2"

  sqs_message_actions = [
    "sqs:ChangeMessageVisibility",
    "sqs:ChangeMessageVisibilityBatch",
    "sqs:DeleteMessage",
    "sqs:DeleteMessageBatch",
    "sqs:GetQueueAttributes",
    "sqs:ReceiveMessage",
    "sqs:SendMessage"
  ]


  ## This map is used to create additional Lambda@Edge functions to be used for cloudfront's Additional Ordered cache behavior which are not handled within the oe-oam common module.
  ## This is not a common scenario. In most cases we do NOT need to create Lambda@Edge functions ooutside of module.
  additional_lae_map = {
    shop_aocb = {
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_shop_ops_config_folder}"
    }
    shop_tx_aocb = {
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_shop_tx_ops_config_folder}"
 
    }
    shop_usn_aocb = {
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_shop_usn_ops_config_folder}"
 
    }
    shop2_aocb = {
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_shop2_ops_config_folder}"
    }
    shop2_tx_aocb = {
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_shop2_tx_ops_config_folder}"
 
    }
    shop2_usn_aocb = {
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_shop2_usn_ops_config_folder}"
 
    }
    signup_aocb = {
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_signup_ops_config_folder}"
    }
    signup_tx_ab = {
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_signup_tx_ops_config_folder}"
    }
    signup_usn_ab = { 
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_signup_usn_ops_config_folder}"
    }
    signup2_aocb = {
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_signup2_ops_config_folder}"
    }
    signup2_tx_ab = {
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_signup2_tx_ops_config_folder}"
    }
    signup2_usn_ab = { 
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_signup2_usn_ops_config_folder}"
    }
  }


  # Used in Cross-Account-Role module
  policy_type = "Service"


  de_tx_oam_cognito_messaging_config = {
    cognito_from_email     = "noreply-nonprod@support.directenergy.com" // HelloNonProdOam@directenergy.com 
    reply_to_email_address = "noreply-nonprod@support.directenergy.com" // HelloNonProd@directenergy.com
    #cognito_email_verification_subject = "Direct Energy - Online Account - Verification Code"
    #cognito_email_verification_message = file("${path.module}/templates/email/de_tx_oam_email_verification_message.html.tpl")
    #cognito_email_invitation_subject   = "Direct Energy - Online Account Update"
    #cognito_email_invitation_message   = file("${path.module}/templates/email/de_tx_oam_email_invitation_message.html.tpl")
    #cognito_sms_invitation_message     = "Your username is {username} and temporary password is {####}"
    # Set this to false the very first time you run TF when the lambda does not exist
    is_cognito_trigger_enabled   = true
    pre_authentication_function  = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.de}:function:CognitoTriggerRouter"
    post_authentication_function = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.de}:function:CognitoTriggerRouter"
    custom_message_function      = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.de}:function:CognitoTriggerRouter"
    post_confirmation_function   = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.de}:function:CognitoTriggerRouter"
  }

  de_east_account_cognito_messaging_config = {
    cognito_from_email     = "noreply-nonprod@support.directenergy.com" // HelloNonProdAccount@directenergy.com
    reply_to_email_address = "noreply-nonprod@support.directenergy.com" // HelloNonProd@directenergy.com
    #cognito_email_verification_subject = "Direct Energy - Online Account - Verification Code"
    #cognito_email_verification_message = file("${path.module}/templates/email/de_east_account_email_verification_message.html.tpl")
    #cognito_email_invitation_subject   = "Direct Energy - Online Account Update"
    #cognito_email_invitation_message   = file("${path.module}/templates/email/de_east_account_email_invitation_message.html.tpl")
    #cognito_sms_invitation_message     = "Your username is {username} and temporary password is {####}"
    # Set this to false the very first time you run TF when the lambda does not exist
    is_cognito_trigger_enabled   = true
    pre_authentication_function  = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.de}:function:CognitoTriggerRouter"
    post_authentication_function = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.de}:function:CognitoTriggerRouter"
    custom_message_function      = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.de}:function:CognitoTriggerRouter"
    post_confirmation_function   = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.de}:function:CognitoTriggerRouter"
  }


  s3_read_actions       = ["s3:Get*"]
  s3_getobject_actions  = ["s3:GetObject"]
  s3_listbucket_actions = ["s3:ListBucket"]
  s3_write_actions = [
    "s3:DeleteObject*",
    "s3:PutObject*"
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
    "ses:SendTemplatedEmail",
    "ses:GetTemplate"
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
  
  environment_account_managed_policies = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole",
    "AWSXRayDaemonWriteAccess"
  ]

  secrets_manager_read_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue",
    "secretsmanager:ListSecrets"
  ]

  dynamo_db_basic_actions = [
    "dynamodb:GetItem",
    "dynamodb:BatchGetItem",
    "dynamodb:Scan",
    "dynamodb:Query",
    "dynamodb:ConditionCheckItem"
  ]

  dynamo_db_list_actions = [
    "dynamodb:ListTables"
  ]

  network_interface_actions = [
    "ec2:CreateNetworkInterface",
    "ec2:DeleteNetworkInterface",
    "ec2:ModifyNetworkInterfaceAttribute"
  ]

  vpc_actions = [
    "ec2:DescribeAvailabilityZones",
    "ec2:DescribeInternetGateways",
    "ec2:DescribeSubnets",
    "ec2:DescribeVpcs",
    "ec2:DescribeSecurityGroups",
    "ec2:DescribeDhcpOptions",
    "ec2:DescribeNetworkInterfaces"
  ]
  
  describe_logGroups_actions = [
    "logs:DescribeLogGroups"
  ]

  describe_logstreams_actions =[
    "logs:DescribeLogStreams"
  ]
 
  create_loggroup_actions =[
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:PutLogEvents"
  ]
   
  iam_pass_role_actions = [
    "iam:PassRole"
  ]
 
  rds_de_cluster = {
    engine                       = "aurora-mysql"
    engine_mode                  = "provisioned"
    engine_version               = "8.0.mysql_aurora.3.09.0"
    backup_retention_period      = 14
    preferred_backup_window      = "08:00-09:59"
    preferred_maintenance_window = "Sun:10:00-Sun:11:59"
    family                       = "aurora-mysql8.0"
    instance_class               = "db.serverless"
    instance_count               = 2
    availability_zone_count      = 3
    skip_final_snapshot          = true
    storage_encrypted            = true
    logs_to_send_cloudwatch      = ["audit", "error", "general"]
    ca_cert_identifier           = "rds-ca-rsa4096-g1"
    apply_immediately            = true
    auto_minor_version_upgrade   = false
    performance_insights_enabled = true
    performance_insights_retention_period = 7
    monitoring_interval          = 60

    scaling_config = {
      min_capacity = 10  # Minimum number of Aurora capacity units (ACUs)
      max_capacity = 60 # Maximum number of Aurora capacity units (ACUs)
    }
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

  
  rds_cluster_app_db_credentials = {
    "username" : "de_app_user"
    "password" : random_password.de_app_password.result
  }

  rds_proxy_de_db_refresh_rwd_credentials = {  
    "username" : "de_db_refresh_rwd"
    "password" : random_password.de_db_refresh_rwd.result
  }
  
  de_admin_secrets = {
    "rds_master_username" : "de_master"
    "rds_master_password" : random_password.master_db_password.result
    "rds_dba_username" : "de_app_dba"
    "rds_dba_password" : random_password.de_dba_password.result
  }

  rds_proxy_de_db_app_devqa_readonly_credentials = {  
    "username" : "de_app_devqa_read"
    "password" : random_password.de_app_devqa_readonly.result
  }
  
  rds_proxy_de_db_perf_monitor_credentials = {
    "username" : "perf_monitor"
    "password" : random_password.de_perf_monitor_password.result
  }
  
  # Placeholder to set global DB cluster parameters
  rds_cluster_parameters = [
    {
      name         = "server_audit_logging",
      value        = 1,
      apply_method = "immediate"
    },
    {
      name         = "innodb_lock_wait_timeout",
      value        = 3600,
      apply_method = "immediate"
    },
    { 
      name         = "net_read_timeout",
      value        = "600",
      apply_method = "immediate"
    },
    {
      name         = "net_write_timeout",
      value        = "600",
      apply_method = "immediate"
    },
    {
      name         = "wait_timeout",
      value        = "300",
      apply_method = "immediate"
    },
    {
      name         = "max_allowed_packet",
      value        = "1073741824", # 1GB 
      apply_method = "immediate"
    },
    {
      name         = "innodb_strict_mode",
      value        = 0,
      apply_method = "immediate"
    },
    {
      name         = "slow_query_log"
      value        = 1
      apply_method = "immediate"
    }
  ]

  rds_db_parameters = [
    {
      name         = "general_log",
      value        = 1,
      apply_method = "immediate"
    },
    { 
      name         = "net_read_timeout",
      value        = "300",
      apply_method = "immediate"
    },
    {
      name         = "net_write_timeout",
      value        = "300",
      apply_method = "immediate"
    },
    {
      name         = "wait_timeout",
      value        = "300",
      apply_method = "immediate"
    },
    {
      name         = "innodb_lock_wait_timeout",
      value        = 3600,
      apply_method = "immediate"
    },
    {
      name         = "max_allowed_packet", 
      value        = "1073741824", # 1GB 
      apply_method = "immediate"
    }
  ]
}
