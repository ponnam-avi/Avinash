locals {
  aws_account_id = {
    nrg_pci_dev = "132995725112"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Web-AWS-PCI"
    OWCostCenter          = "177501"
    OWCompanyCode         = "0121"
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

  resolved_app_tier_ami_owners = compact(concat(tolist(["self", "amazon", "aws-marketplace", "microsoft"]), tolist([local.aws_account_id.nrg_pci_dev])))

  root_domain                              = "nrgdigitalawscloud.com"
  root_nrg_domain                          = "nrg.com"
  call_retrieval_site_domain_name          = "archives.${local.zone_prefix}.${local.root_domain}"
  call_retrieval_external_site_domain_name = "dev-mash.nrg.com"

  zone_prefix     = replace(local.account, "_", "-")
  zone_nrg_prefix = "businessdigital"

  environment = "dev"

  s3_ops_bucket_name                 = data.terraform_remote_state.nrg_pci_dev_workspace.outputs.s3_digital_ops_assets_bucket_id
  s3_ops_bucket_arn                  = data.terraform_remote_state.nrg_pci_dev_workspace.outputs.s3_digital_ops_assets_bucket_arn
  s3_ops_bucket_regional_domain_name = data.terraform_remote_state.nrg_pci_dev_workspace.outputs.s3_digital_ops_assets_bucket_domain_name

  company                                     = "nrg"
  brand                                       = "corp"
  project                                     = "call-recordings"
  account                                     = "nrg_pci_dev"
  app_display_name                            = "call-retrieval"
  sam_bucket_call_retrieval_app_folder_path   = "call-retrieval-app/"
  s3_nrg_pci_call_retrieval_ops_config_folder = "nrg_pci/dev/call-retrieval"
  private_api_gateways                        = toset(["call-retrieval-api"])
  website_config_index_suffix                 = "index.html"

  call_recording_cognito_messaging_config = {
    cognito_from_email     = "smalvi1@nrg.com" // 
    reply_to_email_address = "smalvi1@nrg.com" // 
    #cognito_email_verification_subject = "Reliant OAM - Online Account - Verification Code"
    #cognito_email_verification_message = file("${path.module}/templates/email/reliant_oam_email_verification_message.html.tpl")
    #cognito_email_invitation_subject   = "Reliant OAM - Online Account Update"
    #cognito_email_invitation_message   = file("${path.module}/templates/email/reliant_oam_email_invitation_message.html.tpl")
    #cognito_sms_invitation_message     = "Your username is {username} and temporary password is {####}"
    # Set this to false the very first time you run TF when the lambda does not exist
    is_cognito_trigger_enabled = false
    #user_migration_function      = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:function:CognitoTriggerRouter"
    #post_authentication_function = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:function:CognitoTriggerRouter"    
  }

  rds_call_retrieval_cluster = {
    engine                  = "aurora-mysql"
    engine_mode             = "provisioned"
    engine_version          = "8.0"
    instance_class          = "db.serverless"
    availability_zone_count = 3
    backup_retention_period = 7
    preferred_backup_window = "02:00-04:00"
    family                  = "aurora-mysql8.0"
    skip_final_snapshot     = true
    storage_encrypted       = true
    logs_to_send_cloudwatch = ["audit", "error", "general", "slowquery"]
    ca_cert_identifier      = "rds-ca-rsa2048-g1"
    apply_immediately       = true

    scaling_config = {
      min_capacity = 2  # Minimum number of Aurora capacity units (ACUs)
      max_capacity = 16 # Maximum number of Aurora capacity units (ACUs)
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


  call_retrieval_admin_secrets = {
    "rds_master_username" : "call_retrieval_master"
    "rds_master_password" : random_password.master_db_password.result
    "rds_dba_username" : "call_retrieval_app_dba"
    "rds_dba_password" : random_password.call_retrieval_app_dba_password.result
  }

  call_retrieval_app_db_credentials = {
    "username" : "call_retrieval_app_user"
    "password" : random_password.call_retrieval_app_password.result
  }


  vendors = {
    voxai = {
      lifecycle_rule = "archival"
      inventory      = false
      prefix         = "/"
    },
    tpv = {
      lifecycle_rule = "archival"
      inventory      = false
      prefix         = "/"
    }
    verint = {
      lifecycle_rule = "archival"
      inventory      = false
      prefix         = "/"
    }
    btverint = {
      lifecycle_rule = "archival"
      inventory      = false
      prefix         = "/"
    }
    cxone = {
      lifecycle_rule = "archival"
      inventory      = true
      prefix         = "audio_files/"
    }
    calabrio = {
      lifecycle_rule = "archival"
      inventory      = false
      prefix         = "/"
    }
    agr = {
      lifecycle_rule = "archival"
      inventory      = false
      prefix         = "/"
    }
  }

  # Get references to aws datasync source secrets from secrets manager
  aws_datasync_source_secrets_kv = nonsensitive(data.aws_secretsmanager_secret_version.aws_datasync_source_secrets_version.secret_string)
  call_retrieval_admin_secret_kv = nonsensitive(data.aws_secretsmanager_secret_version.admin_secrets_version.secret_string)


  aws_datasync_ami_data_host_configs = {
    hostname_ag1_az1 = "awlinawdsd01"
    webops_user      = "webops"
    autoscale_config = {
      ami                     = "ami-012fc8ce98455d236" // Obtained via : aws ssm get-parameter --name /aws/service/datasync/ami --region us-east-1
      availability_zone_count = 1
      deregistration_delay    = 150
      desired_capacity        = 1
      min_size                = 1
      max_size                = 1
      instance_type           = "m5.2xlarge"
      keypair_name            = "nrg-pci-dev-app-key"
      datasync_agent1_ip_az1  = "10.124.57.132"
      encrypt_ebs             = true
      detailed_monitoring     = true
      asg_health_check_type   = "EC2"
      ingress_port            = 443
      egress_port             = 443
      target_type             = "instance"
    }
  }

  aws_datasync_agent_security_group_map = {
    ssh = {
      port        = 22
      protocol    = "tcp"
      description = "Allow SSH traffic"
    },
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

  nrg_network_cidr = "10.0.0.0/8"

  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

  # Settings used to define custom IAM policies for application specific service accounts

  # Used in Cross-Account-Role module
  policy_type = "Service"

  # Settings used to define custom IAM policies for application specific service accounts
  environment_account_managed_policies = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole",
    "AWSXRayDaemonWriteAccess"
  ]

  s3_list_bucket_actions = [
    "s3:GetBucketLocation",
    "s3:ListBucket",
    "s3:ListBucketMultipartUploads"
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
    "s3:PutObjectTagging",
    "s3:ReplicateDelete",
    "s3:ReplicateObject",
    "s3:RestoreObject"
  ]

  s3_aws_datasync_actions = [
    "s3:AbortMultipartUpload",
    "s3:DeleteObject",
    "s3:GetObject",
    "s3:ListMultipartUploadParts",
    "s3:PutObject",
    "s3:GetObjectTagging",
    "s3:PutObjectTagging"
  ]

  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:DescribeLogStreams",
    "logs:PutLogEvents",
    "logs:PutLogEventsBatch"
  ]

  ec2_read_actions = [
    "ec2:DescribeAddresses",
    "ec2:DescribeInstances",
    "ec2:DescribeTags"
  ]

  ec2_manage_actions = [
    "ec2:CreateTags"
  ]


  s3_read_actions       = ["s3:Get*"]
  s3_getobject_actions  = ["s3:GetObject"]
  s3_listbucket_actions = ["s3:ListBucket"]
  s3_write_actions = [
    "s3:DeleteObject*",
    "s3:PutObject*"
  ]

  api_gateway_actions = [
    "apigateway:*"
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

  cognito_manage_actions = [
    "cognito-idp:AdminDeleteUserAttributes"
  ]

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
    "iam:PassRole"
  ]

  secrets_manager_read_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue",
    "secretsmanager:ListSecrets"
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
    "sns:Publish"
  ]

  lambda_actions = [
    "lambda:DeleteFunction",
    "lambda:InvokeFunction",
    "lambda:ListVersionsByFunction"
  ]


}
