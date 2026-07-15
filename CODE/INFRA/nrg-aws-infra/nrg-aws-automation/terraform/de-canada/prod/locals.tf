locals {
  aws_account_id = {
    de_canada_prod = "512713925502"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Web-AWS-DE-Canada"
    OWCostCenter          = "177501"
    OWCompanyCode         = "7006"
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

  datalake_iam_role_arn = "arn:aws:iam::558224281434:role/svc-nrg-datalake-eda-gcp-databricks-access-iam-role-prod"

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  root_domain = "nrgdigitalawscloud.com"
  zone_prefix = replace(local.account, "_", "-")


  oe_api_gw_domain_name  = "${local.brand}-${local.project}-api.shop"
  oam_api_gw_domain_name = "${local.brand}-${local.project}-api.account"
  oe_site_domain_name    = "shop.${local.zone_prefix}.${local.root_domain}"
  oam_site_domain_name   = "account.${local.zone_prefix}.${local.root_domain}"

  private_zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.de_canada_prod_private_zone_id

  company     = "nrg"
  brand       = "de"
  project     = "canada"
  account     = "de_canada_prod"
  environment = "prod"

  nrg_network_cidr = "10.0.0.0/8"

  public_api_gateways = toset(["mobile-api"])

  # Email used for SES Sender Identity
  ses_identity_email = "noreply-decanada@directenergy.ca"

  s3_de_canada_shop_ops_config_folder_prod    = "de_canada/prod/shop"
  s3_de_canada_account_ops_config_folder_prod = "de_canada/prod/account"
  sam_bucket_de_canada_mobile_api_folder_path = "mobile-api"

  opensearch_config = {
    package_name      = "address-abbreviations"
    source_path       = "${path.module}/config/opensearch"
    package_filename  = "address-abbreviations.txt"
    s3_package_folder = "package_config"
  }

  # Cognito related configurations
  cognito_password_policy = {
    minimum_length                   = 8,
    require_lowercase                = true,
    require_numbers                  = true,
    require_symbols                  = true,
    require_uppercase                = true,
    temporary_password_validity_days = 7
  }

  # Need to disable ALLOW_USER_PASSWORD_AUTH after user migration is done
  cognito_auth_flows = [
    "ALLOW_CUSTOM_AUTH",
    "ALLOW_USER_PASSWORD_AUTH",
    "ALLOW_USER_SRP_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH"
  ]

  ders_cognito_messaging_config = {
    cognito_from_email                 = "Regulated@directenergy.ca"
    cognito_email_verification_subject = "Direct Energy Regulated Services - Online Account - Verification Code"
    cognito_email_verification_message = file("${path.module}/templates/email/ders_email_verification_message.html.tpl")
    cognito_email_invitation_subject   = "Direct Energy Regulated Services - Online Account Update"
    cognito_email_invitation_message   = file("${path.module}/templates/email/ders_email_invitation_message.html.tpl")
    cognito_sms_invitation_message     = "Your username is {username} and temporary password is {####}"
  }

  dep_cognito_messaging_config = {
    cognito_from_email                 = "Hello@directenergy.ca"
    cognito_email_verification_subject = "Direct Energy - Online Account - Verification Code"
    cognito_email_verification_message = file("${path.module}/templates/email/dep_email_verification_message.html.tpl")
    cognito_email_invitation_subject   = "Direct Energy - Online Account Update"
    cognito_email_invitation_message   = file("${path.module}/templates/email/dep_email_invitation_message.html.tpl")
    cognito_sms_invitation_message     = "Your username is {username} and temporary password is {####}"
  }

  cognito_app_client_behavior = {
    prevent_user_existence_errors = "ENABLED"
    id_token_validity             = 15
    access_token_validity         = 15
    refresh_token_validity        = 30
  }

  # Set this to false the very first time you run TF when the lambda does not exist
  cognito_integrations = {
    is_cognito_trigger_enabled   = true
    post_authentication_function = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.de_canada_prod}:function:CognitoTriggerRouter"
    pre_sign_up_function         = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.de_canada_prod}:function:CognitoTriggerRouter"

  }

  open_search = {
    instance_type                                            = "t3.medium.search"
    automated_snapshot_start_hour                            = "23"
    engine_version                                           = "OpenSearch_2.11"
    availability_zone_count                                  = 3
    ebs_volume_size                                          = 100
    advanced_security_options_enabled                        = true
    advanced_security_options_internal_user_database_enabled = true
    node_to_node_encryption_enabled                          = true
    encrypt_at_rest_enabled                                  = true
    logging = {
      index       = true
      search      = true
      application = false
      audit       = false
    }
  }

  de_canada_prod_nrg_spec_svc = {

    autoscale_config = {
      availability_zone_count = 4
      min_capacity            = 1
      max_capacity            = 2
      web_port_http           = 80
      web_port_https          = 443
      target_type             = "ip"
      health_check_interval   = "30"
      health_check_path       = "/"
      healthy_threshold       = "3"
      unhealthy_threshold     = "2"
    }
  }

  de_canada_prod_alb_security_group_map = {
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

  # todo: identify the reason for Unused variable 
  de_canada_prod_ecs_security_group_map = {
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

  rds_oe_cluster = {
    engine                  = "aurora-mysql"
    engine_version          = "8.0.mysql_aurora.3.08.2"
    backup_retention_period = 5
    preferred_backup_window = "02:00-04:00"
    family                  = "aurora-mysql8.0"
    instance_class          = "db.t3.medium"
    instance_count          = 2
    availability_zone_count = 3
    skip_final_snapshot     = true
    storage_encrypted       = true
    logs_to_send_cloudwatch = ["audit", "error", "general"]
    ca_cert_identifier      = "rds-ca-rsa2048-g1"
    apply_immediately       = true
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
    "username" : "${local.brand}_${local.project}_master"
    "password" : random_password.db_password.result
  }

  # This is the initial db read only username/password added to Secrets Manager
  rds_cluster_readonly_db_credentials = {
    "username" : "${local.brand}_${local.project}_db_readonly_user"
    "password" : random_password.oe_rds_readonly_password.result
  }

  # This is the inital OE App username/password added to Secrets Manager
  rds_cluster_app_db_credentials = {
    "username" : "${local.brand}_${local.project}_app_user"
    "password" : random_password.app_password.result
  }

  # This is the inital OE App DBA username/password added to Secrets Manager
  rds_cluster_app_dba_db_credentials = {
    "username" : "${local.brand}_${local.project}_app"
    "password" : random_password.oe_app_dba_password.result
  }

  # This is the inital IRW ETL username/password added to Secrets Manager
  rds_cluster_irw_db_credentials = {
    "username" : "irw_user"
    "password" : random_password.irw_password.result
  }

  # This is the inital Choice DB username/password added to Secrets Manager
  rds_cluster_choice_db_credentials = {
    "username" : "choice_aws_user"
    "password" : random_password.choice_db_password.result
  }

  # Get db master username/password from Secrets Manager to reference in RDS Cluster setup
  secret_manager_master_db_credentials = jsondecode(
    aws_secretsmanager_secret_version.oe_db_creds_secret_version.secret_string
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
  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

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

  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:PutLogEvents",
    "logs:DescribeLogStreams"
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

  # idenitfy the reason for unused variable
  cognito_manage_actions = [
    "cognito-idp:AdminDeleteUserAttributes"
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

  # todo: identify the reason for unused variable
  elasticsearch_http_actions = [
    "es:HTTP*"
  ]

  # todo: identify the reason for unused variable
  elastic_container_registry_read_actions = [
    "ecr:GetAuthorizationToken",
    "ecr:BatchCheckLayerAvailability",
    "ecr:GetDownloadUrlForLayer",
    "ecr:BatchGetImage"
  ]

  iam_pass_role_actions = [
    "iam:PassRole"
  ]

  # todo: identify the reason for unused variable
  kms_full_access = [
    "kms:*"
  ]

  # todo: identify the reason for unused variable
  kms_actions = [
    "kms:Describe*",
    "kms:GenerateDataKey",
    "kms:Decrypt"
  ]

  lambda_actions = [
    "lambda:DeleteFunction",
    "lambda:InvokeFunction",
    "lambda:ListVersionsByFunction"
  ]

  opensearch_http_actions = [
    "es:HTTP*"
  ]

  s3_read_actions = [
    "s3:Get*"
  ]

  # todo: identify the reason for unused variable
  s3_list_bucket = [
    "s3:ListBucket"
  ]

  s3_write_actions = [
    "s3:DeleteObject*",
    "s3:PutObject*"
  ]

  secrets_manager_read_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue",
    "secretsmanager:ListSecrets"
  ]

  # todo: identify the reason for unused variable
  secrets_manager_write_actions = [
    "secretsmanager:CreateSecret",
    "secretsmanager:DeleteSecret",
    "secretsmanager:PutSecretValue"
  ]

  sns_topic_actions = [
    "sns:ListSubscriptionsByTopic",
    "sns:Subscribe",
    "sns:Publish"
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

  ssm_read_actions = [
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:GetParametersByPath",
    "ssm:DescribeParameters"
  ]

  ses_actions = [
    "SES:SendTemplatedEmail"
  ]

  ses_mail_actions = [
    "SES:SendEmail",
    "SES:SendRawEmail"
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


  target_group_config = {
    spec-billing-services-tg = {
      port        = 3580
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 29
        port                = 3580
        path                = "/billing-services/billing/smoketest"
        protocol            = "HTTP"
        matcher             = "200"
      }
      listener_rules = {
        priority     = 1
        path_pattern = "/billing-services*"
      }
    },
    spec-history-services-tg = {
      port        = 3640
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 29
        port                = 3640
        path                = "/history-services/history/smoketest"
        protocol            = "HTTP"
        matcher             = "200"
      }
      listener_rules = {
        priority     = 2
        path_pattern = "/history-services*"
      }
    },
    spec-payment-services-tg = {
      port        = 3570
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 29
        port                = 3570
        path                = "/payment-services/payment/smoketest"
        protocol            = "HTTP"
        matcher             = "200"
      }
      listener_rules = {
        priority     = 3
        path_pattern = "/payment-services*"
      }
    },
    spec-preferences-services-tg = {
      port        = 3620
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 29
        port                = 3620
        path                = "/preferences-services/preference/smoketest"
        protocol            = "HTTP"
        matcher             = "200"
      }
      listener_rules = {
        priority     = 4
        path_pattern = "/preferences-services*"
      }
    },
    spec-profile-services-tg = {
      port        = 3590
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 29
        port                = 3590
        path                = "/profile-services/profile/smoketest"
        protocol            = "HTTP"
        matcher             = "200"
      }
      listener_rules = {
        priority     = 5
        path_pattern = "/profile-services*"
      }
    },
    spec-registration-services-tg = {
      port        = 3540
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 29
        port                = 3540
        path                = "/registration-services/reg/smoketest"
        protocol            = "HTTP"
        matcher             = "200"
      }
      listener_rules = {
        priority     = 6
        path_pattern = "/registration-services*"
      }
    },
    spec-swap-services-tg = {
      port        = 3600
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 29
        port                = 3600
        path                = "/swap-services/swap/smoketest"
        protocol            = "HTTP"
        matcher             = "200"
      }
      listener_rules = {
        priority     = 8
        path_pattern = "/swap-services*"
      }
    },
    spec-tos-services-tg = {
      port        = 3610
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 29
        port                = 3610
        path                = "/tos-services/tos/smoketest"
        protocol            = "HTTP"
        matcher             = "200"
      }
      listener_rules = {
        priority     = 9
        path_pattern = "/tos-services*"
      }
    }
  }
  # Define SQS queue properties here
  sqs_queues = {
    //common properties
    default_max_message_size = 262144

    queue_delay_seconds              = 120
    queue_message_retention_seconds  = 604800 // 7 days
    queue_visibility_timeout_seconds = 43200  // 12 hours
    dlq_delay_seconds                = 0
    dlq_message_retention_seconds    = 604800 // 7 days
    dlq_visibility_timeout_seconds   = 30     // 30 seconds

    //queue specific properties
    online_enrollment_queue_name = "online-enrollment-post-processor-queue"
    online_enrollment_dlq_name   = "online-enrollment-post-processor-dlq"

    offline_enrollment_queue_name = "offline-enrollment-post-processor-queue"
    offline_enrollment_dlq_name   = "offline-enrollment-post-processor-dlq"

    mobile_alerts_queue_name = "mobile-alerts-queue"
    mobile_alerts_dlq_name   = "mobile-alerts-dlq"
  }
  sns_topics = {
    oe_index_topic_name = "oe-index-request-sns-topic"
    oe_ops_topic_name   = "oe-ops-team-alert-sns-topic"
  }
  ecs_cluster_capacity_providers = {
    available_providers = ["FARGATE", "FARGATE_SPOT"]
    default_provider    = "FARGATE"
    default_base        = 1
    default_weight      = 4
  }
}
