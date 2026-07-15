locals {
  aws_account_id = {
    nrg_dev   = "637526694717"
    nrg_prod  = "696972039301"
    nrg_stage = "225754802699"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Web-AWS-Sitecore-Microsites"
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
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.ccoe_mandatory_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  root_domain        = "nrgdigitalawscloud.com"
  zone_prefix        = replace(local.account, "_", "-")
  site_prefix        = "sitecore-cd"
  environment        = "dev"
  api_gw_domain_name = "${local.project}-api"

  company = "nrg"
  brand   = "nrg"
  project = "sitecore"
  account = "nrg_dev"

  nrg_network_cidr = "10.0.0.0/8"

  # Config values for NRG Dev Sitecore KMS Key
  nrg_dev_sitecore_kms = {
    key_usage                = "ENCRYPT_DECRYPT"
    customer_master_key_spec = "SYMMETRIC_DEFAULT"
    deletion_window_in_days  = 30
    is_enabled               = true
    enable_key_rotation      = false
  }

  # List of Sitecore managed domains (Public/Internet facing) used to create ACM records and assign to load balancer
  sitecore_public_domains = [
    "reliantstormcenter",
    "cirroenergy-blog",
    "directenergy-blog"
  ]

  # List of Sitecore managed domains (Private/Internal facing) used to create ACM records and assign to load balancer
  sitecore_internal_domains = [
    "brandguide",
    "nrgenergy-mod",
    "greenmountain-brand"
  ]

  # List of FQDNs set aliases attribute on Cloudfront Distribution
  sitecore_cloudfront_fqdns = [
    "dev-www.reliantstormcenter.com",
    "dev-blog.cirroenergy.com",
    "dev-blog.directenergy.com"
  ]

  # Map of external SSL certificates used to import into ACM to create certs
  external_ssl_certs = {
    sitecore_cloudfront_san_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_dev_sitecore_cloudfront_san_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_dev_sitecore_cloudfront_san_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_dev_sitecore_cloudfront_san_ssl_cert_private_key.secret_string)
    },
    mod_nrgenergy_com = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_dev_sitecore_mod_nrgenergy_com_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_dev_sitecore_mod_nrgenergy_com_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_dev_sitecore_mod_nrgenergy_com_ssl_cert_private_key.secret_string)
    },
    brandguide_nrg_com = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_dev_sitecore_brandguide_nrg_com_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_dev_sitecore_brandguide_nrg_com_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_dev_sitecore_brandguide_nrg_com_ssl_cert_private_key.secret_string)
    },
    brand_greenmountain_com = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_dev_sitecore_brand_greenmountain_com_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_dev_sitecore_brand_greenmountain_com_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_dev_sitecore_brand_greenmountain_com_ssl_cert_private_key.secret_string)
    }
  }

  # Domain name for Solr cluster used to create ACM records and assign to load balancer
  sitecore_solr_domain = "sitecore-solr"

  ####################
  #
  # AMI Permissions Map to share ami's with accounts.
  #
  # Note: For each AMI, add the ami_id and list of accounts to an entry in the shared_ami_map
  #
  #     *** THIS IS ONLY NEEDED IN DEV. ALL OTHER ENVIRONMENTS THIS SHOULD NOT BE PRESET ***
  #
  ####################
  shared_ami_map = {
    # CentOS AMI - Solr Base Image
    centos_solr = {
      ami = "ami-0fbb6e9b1caed1d2e"
      account_ids = [
        local.aws_account_id.nrg_prod,
        local.aws_account_id.nrg_stage
      ]
    },
    # CentOS AMI - Zookeeper Base Image
    centos_zookeeper = {
      ami = "ami-05ee27121988fb3a8"
      account_ids = [
        local.aws_account_id.nrg_prod,
        local.aws_account_id.nrg_stage
      ]
    }
  }

  #
  #     *** THIS IS ONLY NEEDED IN DEV. ALL OTHER ENVIRONMENTS THIS SHOULD NOT BE PRESET ***
  #
  # For the APIs we need a 1-1 mapping of AMI to account to assign permissions, flatten the map to use in Terraform resource
  ami_mapping = flatten([
    for images in local.shared_ami_map : [
      for account_id in images.account_ids : {
        ami     = images.ami
        account = account_id
      }
    ]
  ])

  # App security group ingress map used to dynamically build security group rules
  sitecore_dmz_alb_security_group_map = {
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

  sitecore_app_security_group_map = {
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
    icmp = {
      port        = -1
      protocol    = "icmp"
      description = "Allow ICMP traffic"
    },
    rdp = {
      port     = 3389
      protocol = "tcp"
    }
  }

  # Solr security group ingress map
  solr_security_group_map = {
    icmp = {
      port        = -1
      protocol    = "icmp"
      description = "Allow ICMP traffic"
    },
    ssh = {
      port        = 22
      protocol    = "tcp"
      description = "Allow SSH traffic"
    },
    solr = {
      port        = 8983
      protocol    = "tcp"
      description = "Allow Solr traffic"
    },
    zookeeper_2181 = {
      port        = 2181
      protocol    = "tcp"
      description = "Allow Zookeeper traffic"
    },
    zookeeper_2888 = {
      port        = 2888
      protocol    = "tcp"
      description = "Allow Zookeeper traffic"
    },
    zookeeper_3888 = {
      port        = 3888
      protocol    = "tcp"
      description = "Allow Zookeeper traffic"
    }
  }

  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

  # Settings for FSx File Share volume
  fsx_file_share = {
    automatic_backup_retention_days   = 7
    copy_tags_to_backups              = true
    daily_automatic_backup_start_time = "08:00"
    deployment_type                   = "MULTI_AZ_1"
    storage_capacity                  = 32
    storage_type                      = "SSD"
    throughput_capacity               = 1024
    weekly_maintenance_start_time     = "7:08:00"
  }

  # Get AWS AD Service Account username/password from Secrets Manager to reference in FSx Shared Filesystem setup and domain join
  secret_manager_aws_ad_service_account_credentials = jsondecode(
    data.aws_secretsmanager_secret_version.nrg_aws_ad_svc_acct.secret_string
  )

  # Config values for Web Load balanced auto-scaled group
  sitecore_content_delivery_autoscale_config = {
    ami                     = "ami-00ffe61aef153191e"
    hostname_prefix         = "wntsitecdd"
    availability_zone_count = 2
    instance_count          = 2
    max_size                = 2
    instance_type           = "c5.xlarge"
    keypair_name            = "nrg-dev-sitecore-app"
    root_volume_size        = 60
    encrypt_ebs             = true
    detailed_monitoring     = true
    asg_health_check_type   = "EC2"
    web_port_http           = 80
    web_port_https          = 443
    target_type             = "instance"
    health_check_interval   = 30
    health_check_path       = "/heartbeat.html"
    ssl_policy              = "ELBSecurityPolicy-2016-08"
  }

  sitecore_content_mgmt_autoscale_config = {
    ami                     = "ami-06af48aead7719eed"
    hostname                = "wntsitecrcmd01"
    cm1_ip_az1              = "10.124.240.36"
    availability_zone_count = 2
    instance_count          = 1
    max_size                = 1
    instance_type           = "c5.large"
    keypair_name            = "nrg-dev-sitecore-app"
    root_volume_size        = 60
    encrypt_ebs             = true
    detailed_monitoring     = true
    asg_health_check_type   = "EC2"
    web_port_http           = 80
    web_port_https          = 443
    target_type             = "instance"
    health_check_interval   = 30
    health_check_path       = "/heartbeat.html"
    ssl_policy              = "ELBSecurityPolicy-2016-08"
  }

  sitecore_processing_node_autoscale_config = {
    ami                   = "ami-06ee1439670d36aa9"
    hostname              = "wntsitecrpnd01"
    ip_az1                = "10.124.240.37"
    availability_zones    = ["us-east-1a"]
    instance_count        = 1
    max_size              = 1
    instance_type         = "c5.large"
    keypair_name          = "nrg-dev-sitecore-app"
    root_volume_size      = 60
    encrypt_ebs           = true
    detailed_monitoring   = true
    asg_health_check_type = "EC2"
  }

  sitecore_utility_node_autoscale_config = {
    ami                   = "ami-064acba093e137946"
    hostname              = "wntsitecrutd01"
    ip_az1                = "10.124.240.38"
    availability_zone     = ["us-east-1a"]
    instance_count        = 1
    max_size              = 1
    instance_type         = "c5.large"
    keypair_name          = "nrg-dev-sitecore-app"
    root_volume_size      = 60
    encrypt_ebs           = true
    detailed_monitoring   = true
    asg_health_check_type = "EC2"
  }

  zookeeper_autoscale_config = {
    ami                     = "ami-0b8c14385629463f4"
    availability_zone_count = 3
    zookeeper1_ip_az1       = "10.124.240.68"
    zookeeper2_ip_az2       = "10.124.244.68"
    zookeeper3_ip_az3       = "10.124.248.68"
    desired_capacity        = 1
    instance_count          = 1
    min_size                = 1
    max_size                = 1
    instance_type           = "c5.large"
    keypair_name            = "nrg-dev-sitecore-app"
    root_volume_size        = 8
    encrypt_ebs             = true
    detailed_monitoring     = true
    asg_health_check_type   = "EC2"
  }

  # Solr autoscale settings
  solr_autoscale_config = {
    ami                     = "ami-0d6302777b78bb60e"
    availability_zone_count = 3
    desired_capacity        = 3
    instance_count          = 3
    min_size                = 3
    max_size                = 3
    instance_type           = "c5.large"
    keypair_name            = "nrg-dev-sitecore-app"
    root_volume_size        = 50
    encrypt_ebs             = true
    detailed_monitoring     = true
    asg_health_check_type   = "EC2"
    target_type             = "instance"
    health_check_interval   = 30
    health_check_path       = "/solr"
    ssl_policy              = "ELBSecurityPolicy-2016-08"
  }

  resolved_app_tier_ami_owners = compact(concat(tolist(["self", "amazon", "aws-marketplace", "microsoft"]), tolist([local.aws_account_id.nrg_dev])))

  rds_sitecore = {
    dev = {
      allocated_storage                   = 500
      allow_major_version_upgrade         = false
      auto_minor_version_upgrade          = true
      availability_zone_count             = 3
      backup_retention_period             = 5
      backup_window                       = "00:00-02:00"
      character_set_name                  = "SQL_Latin1_General_CP1_CI_AS"
      deletion_protection                 = false
      enabled_cloudwatch_logs_exports     = ["agent", "error"]
      engine                              = "sqlserver-se"
      engine_version                      = "15.00.4073.23.v1"
      family                              = "sqlserver-se-15.0"
      iam_database_authentication_enabled = false
      iops                                = 0
      license_model                       = "license-included"
      maintenance_window                  = "Sun:02:00-Sun:04:00"
      max_allocated_storage               = 0
      monitoring_interval                 = 60
      multi_az                            = false
      port                                = 1433
      publicly_accessible                 = false
      storage_type                        = "gp2"
      timezone                            = "Central Standard Time"
      instance_class                      = "db.m5.xlarge"
      skip_final_snapshot                 = true
      storage_encrypted                   = false
    }
  }

  rds_www = {
    dev = {
      allocated_storage                   = 500
      allow_major_version_upgrade         = false
      auto_minor_version_upgrade          = true
      availability_zone_count             = 3
      backup_retention_period             = 5
      backup_window                       = "00:00-02:00"
      character_set_name                  = "SQL_Latin1_General_CP1_CI_AS"
      deletion_protection                 = false
      enabled_cloudwatch_logs_exports     = ["agent", "error"]
      engine                              = "sqlserver-se"
      engine_version                      = "15.00.4073.23.v1"
      family                              = "sqlserver-se-15.0"
      iam_database_authentication_enabled = false
      iops                                = 0
      license_model                       = "license-included"
      maintenance_window                  = "Sun:02:00-Sun:04:00"
      max_allocated_storage               = 0
      monitoring_interval                 = 60
      multi_az                            = false
      port                                = 1433
      publicly_accessible                 = false
      storage_type                        = "gp2"
      timezone                            = "Central Standard Time"
      instance_class                      = "db.m5.xlarge"
      skip_final_snapshot                 = true
      storage_encrypted                   = false
    }
  }

  # This is the inital db master username/password added to Secrets Manager
  rds_sitecore_master_db_credentials = {
    "username" : "${local.project}_master"
    "password" : random_password.sitecore_db_password.result
  }

  # This is the inital RightChoice App username/password added to Secrets Manager
  rds_sitecore_app_db_credentials = {
    "username" : "${local.project}_app_user"
    "password" : random_password.sitecore_app_password.result
  }

  # This is the inital db master username/password added to Secrets Manager
  rds_www_master_db_credentials = {
    "username" : "${local.project}_master"
    "password" : random_password.www_db_password.result
  }

  # This is the inital RightChoice App username/password added to Secrets Manager
  rds_www_app_db_credentials = {
    "username" : "${local.project}_app_user"
    "password" : random_password.www_app_password.result
  }

  # Get db master username/password from Secrets Manager to reference in RDS Cluster setup
  secret_manager_sitecore_master_db_credentials = jsondecode(
    aws_secretsmanager_secret_version.sitecore_db_creds_secret_version.secret_string
  )

  # Get db master username/password from Secrets Manager to reference in RDS Cluster setup
  secret_manager_www_master_db_credentials = jsondecode(
    aws_secretsmanager_secret_version.www_db_creds_secret_version.secret_string
  )

  # Database Parameters
  rds_sitecore_db_parameters = {
    dev = [
      {
        name         = "user connections",
        value        = "200",
        apply_method = "pending-reboot"
      },
      {
        name         = "contained database authentication",
        value        = "1"
        apply_method = "immediate"
      }
    ]
  }

  rds_www_db_parameters = {
    dev = [
      {
        name         = "user connections",
        value        = "200",
        apply_method = "pending-reboot"
      },
      {
        name         = "contained database authentication",
        value        = "1"
        apply_method = "immediate"
      }
    ]
  }

  redis_cluster = {
    dev = {
      availability_zone_count = 1
      engine                  = "redis"
      engine_version          = "3.2.10"
      maintenance_window      = "Sun:02:00-Sun:04:00"
      node_type               = "cache.t3.medium"
      port                    = 6379
    }
  }

  # Settings used to define custom IAM policies for application specific service accounts

  # Used in Cross-Account-Role module
  policy_type = "Service"

  environment_account_managed_policies = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole"
  ]

  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:PutLogEvents",
    "logs:DescribeLogGroups",
    "logs:DescribeLogStreams",
    "logs:PutRetentionPolicy"
  ]

  ec2_read_actions = [
    "ec2:Describe*"
  ]

  kms_full_access = [
    "kms:*"
  ]

  kms_actions = [
    "kms:Describe*",
    "kms:GenerateDataKey",
    "kms:Decrypt"
  ]

  kms_cross_account_actions = [
    "kms:Encrypt",
    "kms:Decrypt",
    "kms:ReEncrypt*",
    "kms:GenerateDataKey*",
    "kms:DescribeKey"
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

  secrets_manager_write_actions = [
    "secretsmanager:CreateSecret",
    "secretsmanager:DeleteSecret",
    "secretsmanager:PutSecretValue"
  ]
}
