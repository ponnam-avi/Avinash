locals {
  aws_account_id = {
    de = "555145400920"
    nrg_shared_tooling_prod = "093085101558"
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
  account          = "de_dev"
  environment      = "dev"
  app_display_name = "DE"
  
  de_oam_api_alerts_sns_topic = "OamOpsTeamAlertTopic"

  download_directory     = "/opt/software"
  logs_directory         = "${local.download_directory}/logs"
  # folder for firengine configs
  s3_fireengine_config_path = "fireengine"
  s3_codedeploy_applicaton  = ["web", "cruncher","app_config"]
  tool_name      = "image_builder"
  FEEnvironment  = "prod"
  CIEnvironment  = "production"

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

  datalake_iam_role_arn = "arn:aws:iam::125501863445:role/svc-nrg-datalake-eda-gcp-databricks-access-iam-role-dev"

  # Merge tag maps into common_tags used on all resources
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.ccoe_mandatory_tags)
  resource_name_prefix = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}"
  

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.environment}"

  root_domain = "nrgdigitalawscloud.com"
  external_root_domain = "directenergy.com"
  zone_prefix = replace(local.account, "_", "-")
  nrg_network_cidr = "10.0.0.0/8"
    
  oe_api_gw_domain_name   = "oe-api"
  shop_site_domain_name   = "shop.${local.zone_prefix}.${local.root_domain}"
  shop2_site_domain_name   = "shop2.${local.zone_prefix}.${local.root_domain}"
  signup_site_domain_name = "signup.${local.zone_prefix}.${local.root_domain}"
  signup2_site_domain_name = "signup2.${local.zone_prefix}.${local.root_domain}"
  

  shop_site_external_domain_name   = "dev-shop.${local.external_root_domain}"
  shop2_site_external_domain_name   = "dev2-shop.${local.external_root_domain}"

  oam_api_gw_domain_name   = "oam-api"
  oam_site_domain_name     = "oam.${local.zone_prefix}.${local.root_domain}"
  account_site_domain_name = "account.${local.zone_prefix}.${local.root_domain}"
  account2_site_domain_name = "account2.${local.zone_prefix}.${local.root_domain}"

  sns_topics        = toset(["oam-ops-alerts"])

  s3_de_shop_ops_config_folder          = "de/dev/shop"
  s3_de_shop_tx_ops_config_folder       = "de/dev/shop/tx"
  s3_de_shop_usn_ops_config_folder      = "de/dev/shop/usn"
  s3_de_shop2_ops_config_folder         = "de/dev/shop2"
  s3_de_shop2_tx_ops_config_folder      = "de/dev/shop2/tx"
  s3_de_shop2_usn_ops_config_folder     = "de/dev/shop2/usn"
  s3_de_signup_ops_config_folder        = "de/dev/signup"
  s3_de_signup_tx_ops_config_folder     = "de/dev/signup/tx"
  s3_de_signup_usn_ops_config_folder    = "de/dev/signup/usn"
  s3_de_signup2_ops_config_folder       = "de/dev/signup2"
  s3_de_signup2_tx_ops_config_folder    = "de/dev/signup2/tx"
  s3_de_signup2_usn_ops_config_folder   = "de/dev/signup2/usn"
  s3_de_oam_ops_config_folder           = "de/dev/oam"
  s3_de_account_ops_config_folder       = "de/dev/account"
  s3_de_account2_ops_config_folder      = "de/dev/account2"

  s3_fireengine_ops_config_folder_dev              = "de/dev/fireengine"
  
  resolved_fireengine_ami_owners = compact(concat(tolist(["self", "amazon", "aws-marketplace", "microsoft"]), tolist([local.aws_account_id.de]), tolist([local.aws_account_id.nrg_shared_tooling_prod])))

  fireengine_web_domain_name          = "fe-web.${local.zone_prefix}.${local.root_domain}"
  fireengine_cruncher_domain_name     = "fe-cruncher.${local.zone_prefix}.${local.root_domain}"
  image_builder_common_secrets_kv = nonsensitive(data.aws_secretsmanager_secret_version.de_common_secret_version.secret_string)

  # Define SQS queue properties here
  # sqs_queues = {
  #   //common properties
  #   default_max_message_size = 262144

  #   queue_delay_seconds              = 120
  #   queue_message_retention_seconds  = 604800 // 7 days
  #   queue_visibility_timeout_seconds = 43200  // 12 hours
  #   dlq_delay_seconds                = 0
  #   dlq_message_retention_seconds    = 604800 // 7 days
  #   dlq_visibility_timeout_seconds   = 30     // 30 seconds

  #   //queue specific properties
  #   forgot_username_queue_name = "ForgotUsernameQueue"
  #   forgot_username_dlq_name   = "ForgotUsernameDLQ"
  # }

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
    signup_tx_aocb = {
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_signup_tx_ops_config_folder}"
    }
    ### Reached character limit Hence renamed from signup_usn_aocb to signup_usn_ab
    signup_usn_ab = { 
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_signup_usn_ops_config_folder}"
    }

    signup2_aocb = {
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_signup2_ops_config_folder}"
    } 
    ### Reached character limit  Hence renamed from signup2_tx_aocb to signup2_tx_ab
    signup2_tx_ab = { 
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_signup2_tx_ops_config_folder}"
    }
    ### Reached character limit Hence renamed from signup2_usn_aocb to signup2_usn_ab
    signup2_usn_ab = { 
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_de_signup2_usn_ops_config_folder}"
    }
  }

  sns_topic_actions = [
    "sns:GetTopicAttributes",
    "sns:ListSubscriptionsByTopic",
    "sns:Subscribe",
    "sns:Publish"
  ]
  # Used in Cross-Account-Role module
  policy_type = "Service"

 # Cognito messaging configurations
  de_tx_oam_cognito_messaging_config = {
    cognito_from_email                 = "noreply-nonprod@support.directenergy.com" // For Prod Hello@directenergy.com
    reply_to_email_address             = "noreply-nonprod@support.directenergy.com"    // For Prod Hello@directenergy.com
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
    cognito_from_email                 = "noreply-nonprod@support.directenergy.com" // For Prod Hello@directenergy.com
    reply_to_email_address             = "noreply-nonprod@support.directenergy.com"        // For Prod Hello@directenergy.com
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

  kms_grants = [
    "CreateGrant",
    "Decrypt",
    "DescribeKey",
    "Encrypt",
    "GenerateDataKey",
    "GenerateDataKeyWithoutPlaintext",
    "ReEncryptFrom",
    "ReEncryptTo"
  ]

  codedeploy_actions = [
   "autoscaling:CompleteLifecycleAction",
   "autoscaling:DeleteLifecycleHook",
   "autoscaling:DescribeAutoScalingGroups",
   "autoscaling:DescribeLifecycleHooks",
   "autoscaling:PutLifecycleHook",
   "autoscaling:RecordLifecycleActionHeartbeat",
   "autoscaling:CreateAutoScalingGroup",
   "autoscaling:UpdateAutoScalingGroup",
   "autoscaling:EnableMetricsCollection",
   "autoscaling:DescribePolicies",
   "autoscaling:DescribeScheduledActions",
   "autoscaling:DescribeNotificationConfigurations",
   "autoscaling:SuspendProcesses",
   "autoscaling:ResumeProcesses",
   "autoscaling:AttachLoadBalancers",
   "autoscaling:AttachLoadBalancerTargetGroups",
   "autoscaling:PutScalingPolicy",
   "autoscaling:PutScheduledUpdateGroupAction",
   "autoscaling:PutNotificationConfiguration",
   "autoscaling:PutWarmPool",
   "autoscaling:DescribeScalingActivities",
   "autoscaling:DeleteAutoScalingGroup",
   "ec2:DescribeInstances",
   "ec2:DescribeInstanceStatus",
   "ec2:TerminateInstances",
   "tag:GetResources",
   "cloudwatch:DescribeAlarms",
   "cloudwatch:PutMetricAlarm",
   "elasticloadbalancing:DescribeLoadBalancers",
   "elasticloadbalancing:DescribeInstanceHealth",
   "elasticloadbalancing:RegisterInstancesWithLoadBalancer",
   "elasticloadbalancing:DeregisterInstancesFromLoadBalancer",
   "elasticloadbalancing:DescribeTargetGroups",
   "elasticloadbalancing:DescribeTargetHealth",
   "elasticloadbalancing:RegisterTargets",
   "elasticloadbalancing:DeregisterTargets"
  ]
  fireengine_codedeploy = {
    compute_platform        = "Server"
    deployment_config_name  = "CodeDeployDefault.OneAtATime"
    deployment_option       = "WITH_TRAFFIC_CONTROL"
    deployment_type         = "IN_PLACE"
    rollback_events         = ["DEPLOYMENT_FAILURE"]
  }
  rds_de_cluster = {
    engine                  = "aurora-mysql"
    engine_mode             = "provisioned"
    engine_version          = "8.0.mysql_aurora.3.09.0"
    backup_retention_period = 7
    preferred_backup_window = "07:00-09:00"
    family                  = "aurora-mysql8.0"
    instance_class          = "db.serverless"
    instance_count          = 2
    availability_zone_count = 3
    skip_final_snapshot     = true
    storage_encrypted       = true
    logs_to_send_cloudwatch = ["audit", "error", "general"]
    ca_cert_identifier      = "rds-ca-rsa4096-g1"
    apply_immediately       = true

    scaling_config = {
      min_capacity = 2  # Minimum number of Aurora capacity units (ACUs)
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

  
  de_admin_secrets = {
    "rds_master_username" : "de_master"
    "rds_master_password" : random_password.master_db_password.result
    "rds_dba_username" : "de_app_dba"
    "rds_dba_password" : random_password.de_dba_password.result
  }

  rds_proxy_de_db_refresh_rwd_credentials = {  
    "username" : "de_db_refresh_rwd"
    "password" : random_password.de_db_refresh_rwd.result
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
    }
  ]

  rds_db_parameters = [
    {
      name         = "general_log",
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
    }
  ]
 
  # Fireengine web autoscale settings
  fireengine_web = {
    webops_user = "webops"
    autoscale_config = {
      ami                     = "ami-053476ee6f71d6332"
      availability_zone_count = 2
      deregistration_delay    = 150
      desired_capacity        = 1
      min_size                = 1
      max_size                = 1
      instance_type           = "m5.large"
      keypair_name            = "de-dev-fireengine"
      root_volume_size        = 50
      encrypt_ebs             = true
      detailed_monitoring     = true
      asg_health_check_type   = "EC2"
      web_port_http           = 80
      web_port_https          = 443
      target_type             = "instance"
      health_check_interval   = 30
      health_check_path       = "/"
      ssl_policy              = "ELBSecurityPolicy-2016-08"
    },
    sssd_config = {
      nrgenergy = {
        simple_allow_groups = ""
      },
      retail = {
        simple_allow_groups = ""
      }
    },
    sudo_groups = {
      power_user = "NRG-DEV-AEM-LOCAL-POWERUSER-SG, NRG-DEV-AEM-LOCAL-POWERUSER-RETAIL-SG"
      admin_user = "NRG-DEV-AEM-LOCAL-ADMINS-SG, NRG-DEV-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    },
    dynatrace_oneagent_config = {
      network_zone        = "nrg-digital-aws-network-zone" // Make sure this value matches with one specified in the installtion url below
      host_group          = "AWS-DEV"
      installation_script = "Dynatrace-OneAgent-Linux-x86-latest.sh"
      api_token           = jsondecode(local.image_builder_common_secrets_kv).dynatrace_digital_api_token
      dt_ca_cert_url      = "https://ca.dynatrace.com/dt-root.cert.pem"
    }
  }
  # Fireengine web autoscale settings
  fireengine_cruncher = {
    webops_user = "webops"
    autoscale_config = {
      ami                     = "ami-0ec33298281e593b7"
      availability_zone_count = 2
      deregistration_delay    = 150
      desired_capacity        = 1
      min_size                = 1
      max_size                = 1
      instance_type           = "m5.2xlarge"
      keypair_name            = "de-dev-fireengine"
      root_volume_size        = 50
      encrypt_ebs             = true
      detailed_monitoring     = true
      asg_health_check_type   = "EC2"
      web_port_http           = 80
      web_port_https          = 443
      target_type             = "instance"
      ssl_policy              = "ELBSecurityPolicy-2016-08"
    },
    sssd_config = {
      nrgenergy = {
        simple_allow_groups = ""
      },
      retail = {
        simple_allow_groups = ""
      }
    },
    sudo_groups = {
      power_user = "NRG-DEV-AEM-LOCAL-POWERUSER-SG, NRG-DEV-AEM-LOCAL-POWERUSER-RETAIL-SG"
      admin_user = "NRG-DEV-AEM-LOCAL-ADMINS-SG, NRG-DEV-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    },
    dynatrace_oneagent_config = {
      network_zone        = "nrg-digital-aws-network-zone" // Make sure this value matches with one specified in the installtion url below
      host_group          = "AWS-DEV"
      installation_script = "Dynatrace-OneAgent-Linux-x86-latest.sh"
      api_token           = jsondecode(local.image_builder_common_secrets_kv).dynatrace_digital_api_token
      dt_ca_cert_url      = "https://ca.dynatrace.com/dt-root.cert.pem"
    }
  }

  # App security group ingress map used to dynamically build security group rules
  de_app_alb_security_group_map = {
    http = {
      port        = 80
      protocol    = "tcp"
      description = "Allow HTTP traffic"
    },
    https = {
      port        = 443
      protocol    = "tcp"
      description = "Allow HTTPS traffic"
    }
  } 
  fireengine_app_security_group_map = {
    http = {
      port        = 80
      protocol    = "tcp"
      description = "Allow HTTP traffic"
    },
    https = {
      port        = 443
      protocol    = "tcp"
      description = "Allow HTTPS traffic"
    },
    ssh = {
      port     = 22
      protocol = "tcp"
    }
  }
}
