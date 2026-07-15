locals {
  aws_account_id = {
    nrg   = "637526694717",
    reliant = "238455410366"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  ############################# Tagging Variables : Start ##########################################

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Web-AWS-DIGITAL-API"
    OWCostCenter          = "177501"
    OWCompanyCode         = "0121"
    OWRegion              = local.aws_region
    OWEnvironment         = local.environment
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    TerraformWorkspace = terraform.workspace
  }

  company = "nrg"
  brand   = "nrg"
  project = "digital-api"
  environment = "dev"
  account = "nrg_dev"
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

  s3_paybank_ops_config_folder_dev              = "paybank/dev"
  s3_bank_ops_config_folder_dev                  = "pci/bank/dev"
  s3_pci_card_ops_config_folder_dev             = "pci/card/dev"
  s3_pci_payment_ops_config_folder_dev          = "pci/payment/dev"

  # Merge tag maps into common_tags used on all resources
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.ccoe_mandatory_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  ############################# Tagging Variables : End ##########################################

  root_domain        = "nrgdigitalawscloud.com"
  zone_prefix        = replace(local.account, "_", "-")
  paybank_domain_name = "paybank.${local.zone_prefix}.${local.root_domain}"
  bank_domain_name    = "bank.${local.zone_prefix}.${local.root_domain}"
  pci_card_domain_name  = "card.${local.zone_prefix}.${local.root_domain}"
  pci_payment_domain_name = "payment.${local.zone_prefix}.${local.root_domain}"
  
  nrg_network_cidr = "10.0.0.0/8"
  nrg_pci_managed_prefix_list_id = "pl-3b927c52"


  sam_bucket_oe_folder_path           = "digital-api/oe/"
  sam_bucket_paybank_folder_path      = "pay-bank/"
  sam_bucket_paybank_services_folder_path = "pay-bank/services/"
  sam_bucket_alt_sales_folder_path    = "digital-api/alt-sales/"
  sam_bucket_oam_folder_path          = "digital-api/oam/"
  sam_bucket_vpp_folder_path          = "digital-api/vpp/"
  sam_bucket_digital_api_folder_path  = "digital-api/"
  sam_bucket_mobile_api_folder_path   = "mobile-api/"
  sam_bucket_sms_api_folder_path      = "sms-api/"
  sam_bucket_cybersource_folder_path      = "cybersource-services/"
  sam_bucket_pay_cc_folder_path      = "pay-cc/"
  recaptcha_brands = toset(["reliant","gmetx","detx","dptx","xetx","cirrotx","streamtx"])
  brands = toset(["reliant","gmetx","detx","dptx","xetx","cirrotx","streamtx"])
  auth_capture_bucket_folder_paths    = toset(["reliant","gmetx","detx","streamtx","cirrotx","xetx"])
  plan_documents_bucket_folder_paths  = toset(["reliant","gmetx","detx","streamtx","cirrotx","xetx"])
  vivint_vpp_bucket_folder_paths      = toset(["dod-enrollments","dod-enrollments/pending","dod-enrollments/processed","dod-enrollments/archived"])
  sms_api_bucket_folder_paths         = toset(["sms-api","sms-api/archived","sms-api/processed","sms-api/smsRetryAlertConfig"])

  public_api_gateways = toset(["oe-public-api","home-api","mobile-api","util-api","paybank-api","sms-api","tools-api"])
  private_api_gateways = toset(["oe-api", "oam-api","pci-jwt-api"])
  nlb_domain_prefix = "api"
  //oe_private_api_gateway_name = "oe-private-api"

  app_display_name = "Digital API"
  
  private_zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_dev_private_zone_id

  api_gw_vpc_endpoint_id = data.terraform_remote_state.nrg_weekly_summary_email.outputs.vpc_endpoint_api_gw
  api_gw_vpc_endpoint_subnet_ids = data.terraform_remote_state.nrg_infrastructure_workspace.outputs.api_vpc_interface_subnets
  api_gw_vpc_endpoint_network_interface_ids = data.terraform_remote_state.nrg_weekly_summary_email.outputs.api_gw_vpc_endpoint_network_interface_ids
  
   
  dynamodb_read_actions = [
    "dynamodb:BatchGetItem",
    "dynamodb:Describe*",
    "dynamodb:List*",
    "dynamodb:GetItem",
    "dynamodb:Query",
    "dynamodb:Scan"
  ]

  rds_read_actions = [
    "rds-db:connect",
    "rds:Describe*",
    "rds:ListTagsForResource"
  ]

  dynamodb_write_actions = [
    "dynamodb:BatchWriteItem",
    "dynamodb:CreateGlobalTable",
    "dynamodb:CreateTable",
    "dynamodb:DeleteTable",
    "dynamodb:DeleteItem",
    "dynamodb:PutItem"
  ]

  dynamodb_manage_actions = [
    "dynamodb:TagResource",
    "dynamodb:UntagResource",
    "dynamodb:UpdateItem",
    "dynamodb:UpdateTable"
  ]

  dynamodb_developer_access = [
    "dynamodb:PartiQLUpdate",
    "dynamodb:PartiQLInsert",
    "dynamodb:PartiQLDelete",
    "dynamodb:PartiQLSelect",
    "dynamodb:BatchExecuteStatement",
  ]

  dynamodb_streams_actions = [
    "dynamodb:DescribeStream",
    "dynamodb:GetRecords",
    "dynamodb:GetShardIterator",
    "dynamodb:ListStreams"
  ]
  
    # Config values for Open Search Cluster
  open_search = {
    instance_type                                            = "m6g.large.elasticsearch"
    automated_snapshot_start_hour                            = "23"
    version                                                  = "OpenSearch_2.11"
    availability_zone_count                                  = 3
    advanced_security_options_enabled                        = true
    advanced_security_options_internal_user_database_enabled = true
    ebs_volume_size                                          = 100
    node_to_node_encryption_enabled                          = true
    encrypt_at_rest_enabled                                  = true
    logging = {
      index       = true
      search      = true
      application = false
      audit       = false
    }
  }

  datalake_iam_role_arn = "arn:aws:iam::125501863445:role/svc-nrg-datalake-eda-gcp-databricks-access-iam-role-dev"

  rds_oe_cluster = {
    engine                  = "aurora-mysql"
    engine_version          =  "8.0.mysql_aurora.3.10.3"
    backup_retention_period = 5
    preferred_backup_window = "02:00-04:00"
    family                  = "aurora-mysql8.0"
    instance_class          = "db.t3.medium"
    //instance_class          = "db.r5.8xlarge"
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
  /*rds_cluster_master_db_credentials = {
    "rds_master_username" : "oe_master"
    "rds_master_password" : random_password.master_db_password.result
  }*/

  rds_cluster_app_db_credentials = {
    "username" : "oe_app_user"
    "password" : random_password.oe_app_password.result
  }

  /*open_search_master_credentials = {
    "open_search_master_username" : "open_search_app_user"
    "open_search_master_password" : random_password.es_app_password.result
  }*/

  /*oe_admin_secrets_mixed = {
    "rds_dba_username" : "oe_app"
    "rds_dba_password" : random_password.oe_dba_password.result
    "rds_irw_username" : "oe_irw_user"
    "rds_irw_password" : random_password.oe_irw_password.result
  }*/
  //oe_admin_secrets = merge(local.rds_cluster_master_db_credentials, local.oe_admin_secrets_mixed, local.open_search_master_credentials)

  # This is the inital OE App username/password added to Secrets Manager
  oe_common_tf_secrets = {
    "open_search_app_username" : "oe_app_user"
    "open_search_app_password" : random_password.os_master_password.result
    "jwt_kms_key" : random_password.oe_irw_password.result    
  }

  oe_admin_secrets = {
    "rds_master_username" : "oe_master"
    "rds_master_password" : random_password.master_db_password.result
    "rds_dba_username" : "oe_app_dba"
    "rds_dba_password" : random_password.oe_dba_password.result
    "rds_irw_username" : "oe_irw_user"
    "rds_irw_password" : random_password.oe_irw_password.result
    "open_search_master_username" : "open_search_master"
    "open_search_master_password" : random_password.os_app_password.result
  }
  
  rds_cluster_oe_dw_read_credentials = {
    "username" : "oe_dw_read"
    "password" : random_password.oe_dw_read_password.result
  }

  rds_cluster_datalake_read_credentials = {
    "username" : "rds_dl_read"
    "password" : random_password.datalake_rds_password.result
  }

  rds_cluster_oe_biz_read_credentials = {
    "username" : "oe_biz_read"
    "password" : random_password.oe_biz_read_password.result
  }
 
  # This is the inital IRW ETL username/password added to Secrets Manager
  rds_cluster_irw_db_credentials = {
    "username" : "oe_irw_user"
    "password" : random_password.oe_irw_password.result
  }
  /*nrg_digital_api_oe_os_creds_secret*/

  # Get db master username/password from Secrets Manager to reference in RDS Cluster setup
 // secret_manager_master_db_credentials_json = jsondecode(local.rds_cluster_master_db_credentials)
  //open_search_master_credentials_json = jsondecode(local.open_search_master_credentials)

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

  # Used in Cross-Account-Role module
  policy_type = "Service"

  # Settings used to define custom IAM policies for application specific service accounts
  environment_account_managed_policies = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole",
    "AWSXRayDaemonWriteAccess"
  ]

  secrets_list = <<EOF
     """ [{ "cirrotx": { 
          "recapkey":"nrg-hdi-dev-sms-cirrotx-recapkey-web",
          "apikey":"nrg-hdi-dev-sms-cirrotx-apikey-web",
          "awssecret":"secrets/kv/digital-api/recaptcha/cirrotx"
        }},
        {"detx" : {
          "recapkey":"nrg-hdi-dev-sms-detx-recapkey-web",
          "apikey":"nrg-hdi-dev-sms-detx-apikey-web",
          "awssecret":"secrets/kv/digital-api/recaptcha/detx"
        }},
        {"streamtx" : {
          "recapkey":"nrg-hdi-dev-sms-streamtx-recapkey-web",
          "apikey":"nrg-hdi-dev-sms-streamtx-apikey-web",
          "awssecret":"secrets/kv/digital-api/recaptcha/streamtx"
        }},
        {"dptx" : {
          "recapkey":"nrg-hdi-dev-sms-dptx-recapkey-web",
          "apikey":"nrg-hdi-dev-sms-dptx-apikey-web",
          "awssecret":"secrets/kv/digital-api/recaptcha/dptx"
        }},
        {"xetx" : {
          "recapkey":"nrg-hdi-dev-sms-xetx-recapkey-web",
          "apikey":"nrg-hdi-dev-sms-xetx-apikey-web",
          "awssecret":"secrets/kv/digital-api/recaptcha/xetx"
        }},
        {"gmetx" : {
          "recapkey":"nrg-hdi-dev-sms-gmetx-recapkey-web",
          "apikey":"nrg-hdi-dev-sms-gmetx-apikey-web",
          "awssecret":"secrets/kv/digital-api/recaptcha/gmetx"
        }},
        {"reliant" : {
          "recapkey":"nrg-hdi-dev-sms-reliant-recapkey-web",
          "apikey":"nrg-hdi-dev-sms-reliant-apikey-web",
          "awssecret":"secrets/kv/digital-api/recaptcha/reliant"
        }}
    ] """
    EOF
    
  gcp_project_name = "prj-nrg-dev-shared-security"

  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

  # Email used for SES Sender Identity
  //customer_service_email = "service@nrg.com"
  letter_of_authorization_from_email = "rcservice@reliant.com"
  offer_qc_from_email = "webops@nrg.com"

  ses_mail_actions = [
    "SES:SendEmail",
    "SES:SendRawEmail"
  ]

  ssm_read_actions = [
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:GetParametersByPath",
    "ssm:DescribeParameters"
  ]

  iam_pass_role_actions = [
    "iam:PassRole",
    "iam:CreateServiceLinkedRole"
  ]

  secrets_manager_read_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue",
    "secretsmanager:ListSecrets"
  ]

  secrets_manager_read_write_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue",
    "secretsmanager:ListSecrets",
    "secretsmanager:CreateSecret",
    "secretsmanager:UpdateSecret"
  ]

  secrets_manager_list_all_actions = [
    "secretsmanager:ListSecrets"
  ]

  secrets_manager_retrieve_project_secret_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue"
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

  sns_topic_actions = [
    "sns:ListSubscriptionsByTopic",
    "sns:Subscribe",
    "sns:Publish",
    "SNS:GetTopicAttributes",
    "SNS:SetTopicAttributes",
    "SNS:AddPermission",
    "SNS:RemovePermission",
    "SNS:DeleteTopic",
    "SNS:Receive"
  ]

  lambda_actions = [
    "lambda:DeleteFunction",
    "lambda:InvokeFunction",
    "lambda:ListVersionsByFunction"
  ]

  state_machine_execute_actions = [
    "states:StartSyncExecution",
    "states:ListStateMachines",
    "states:UpdateStateMachine",
    "states:StartExecution",
    "states:TestState"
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

  opensearch_http_actions = [
    "es:HTTP*"
  ]

  api_gateway_actions = [
    "apigateway:*"
  ]

  # Config values for OE KMS Key
  oe_api_kms = {
    key_usage                = "ENCRYPT_DECRYPT"
    customer_master_key_spec = "SYMMETRIC_DEFAULT"
    deletion_window_in_days  = 30
    is_enabled               = true
    enable_key_rotation      = true
  }

  kms_full_access = [
    "kms:*"
  ]

  kms_actions = [
    "kms:Describe*",
    "kms:GenerateDataKey",
    "kms:Decrypt"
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
  /*create_gateway_vpc_endpoints = {
    vpc_id = data.terraform_remote_state.infrastructure_gme.outputs.vpc_id
    route_table_ids = [data.terraform_remote_state.infrastructure_gme.outputs.vpc_default_route_table_id]
    service_names = ["s3", "dynamodb"]
  }
  //api_vpc_interface_subnets
  create_interface_vpc_endpoints = {
    vpc_id = data.terraform_remote_state.infrastructure_gme.outputs.vpc_id
    private_dns_enabled = true
    subnet_ids = values(data.terraform_remote_state.infrastructure_gme.outputs.vpc_endpoint_subnets)
    service_names = ["ssm","secretsmanager", "logs", "sqs", "sns", "execute-api", "xray"] //e.g. ssm, secretsmanager, logs
  }*/

  ecs_cluster_capacity_providers = {
    available_providers = ["FARGATE", "FARGATE_SPOT"]
    default_provider    = "FARGATE_SPOT"
    default_base        = 1
    default_weight      = 4
  }

  # Spec Services security group ingress map used to dynamically build security group rules
  nrg_spec_svc_ecs_security_group_map = {
    registration = {
      port        = 3540
      protocol    = "tcp"
    },
    payment = {
      port        = 3570
      protocol    = "tcp"
    },
    billing = {
      port        = 3580
      protocol    = "tcp"
    },
    profile = {
      port        = 3590
      protocol    = "tcp"
    },
    swap = {
      port        = 3600
      protocol    = "tcp"
    },
    tos = {
      port        = 3610
      protocol    = "tcp"
    },
    preferences = {
      port        = 3620
      protocol    = "tcp"
    },
    history = {
      port        = 3640
      protocol    = "tcp"
    },
    smartstart = {
      port        = 3650
      protocol    = "tcp"
    },
    usagehistory = {
      port        = 3700
      protocol    = "tcp"
    }
  }

  nrg_pci_svc_ecs_security_group_map = {
    make_a_payment = {
      port        = 3800
      protocol    = "tcp"
    },
    autopay = {
      port        = 3802
      protocol    = "tcp"
    },
    payment_methods = {
      port        = 3804
      protocol    = "tcp"
    },
    guestpay = {
      port        = 3806
      protocol    = "tcp"
    },
    autopay_setup = {
      port        = 3808
      protocol    = "tcp"
    },
    balance_due = {
      port        = 3810
      protocol    = "tcp"
    }
  }

  nrg_spec_svc = {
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

  target_group_config = {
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
    spec-smartstart-services-tg = {
      port        = 3650
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 29
        port                = 3650
        path                = "/smartstart-services/smartstart/smoketest"
        protocol            = "HTTP"
        matcher             = "200"
      }
      listener_rules = {
        priority     = 10
        path_pattern = "/smartstart-services*"
      }
    },
    spec-usagehistory-services-tg = {
      port        = 3700
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 29
        port                = 3700
        path                = "/usage-history-services/usagehistory/smoketest"
        protocol            = "HTTP"
        matcher             = "200"
      }
      listener_rules = {
        priority     = 11
        path_pattern = "/usage-history-services*"
      }
    }
  }
# Define SQS queue properties here
sqs_queues = {
  //common properties
  default_max_message_size = 262144

  queue_delay_seconds              = 120
  queue_message_retention_seconds  = 1209600 // 14 days
  queue_visibility_timeout_seconds = 900    // 15 minutes
  dlq_delay_seconds                = 0
  dlq_message_retention_seconds    = 1209600 // 14 days
  dlq_visibility_timeout_seconds   = 300     // 5 minutes

  //queue specific properties
  online_sms_queue_name = "sms-online-processing-queue"
  online_sms_dlq_name   = "sms-online-processing-dlq"

  offline_sms_queue_name = "sms-offline-processing-queue"
  offline_sms_dlq_name   = "sms-offline-processing-dlq"

  optin_sms_queue_name = "sms-optin-queue"
  optin_sms_dlq_name   = "sms-optin-dlq"

  optout_sms_queue_name = "sms-optout-queue"
  optout_sms_dlq_name   = "sms-optout-dlq"

  suspicious_login_queue_name   = "suspicious-login-queue"
  suspicious_login_dlq_name     = "suspicious-login-dlq"  
  }
}