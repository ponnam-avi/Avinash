locals {
  aws_account_id = {
    nrg_prod = "696972039301"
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
  environment        = "prod"
  api_gw_domain_name = "${local.project}-api"

  company = "nrg"
  brand   = "nrg"
  project = "sitecore"
  account = "nrg_prod"

  nrg_network_cidr = "10.0.0.0/8"

  # Sitecore Prefix used in CMS to preview sites before publishing to Prod
  sitecore_prelive_suffix = "prelive"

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
    "www.reliantstormcenter.com",
    "reliantstormcenter.com",
    "blog.cirroenergy.com",
    "blog.directenergy.com"
  ]

  # List of FQDNs set on brand_greenmountain_comSitecore CMS ALB Listener Rule
  sitecore_internal_fqdns = [
    "mod.nrgenergy.com",
    "brandguide.nrg.com",
    "brand.greenmountain.com"
  ]

  # Map of external SSL certificates used to import into ACM to create certs
  external_ssl_certs = {
    sitecore_cloudfront_san_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_sitecore_cloudfront_san_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_sitecore_cloudfront_san_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_sitecore_cloudfront_san_ssl_cert_private_key.secret_string)
    },
    mod_nrgenergy_com = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_sitecore_mod_nrgenergy_com_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_sitecore_mod_nrgenergy_com_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_sitecore_mod_nrgenergy_com_ssl_cert_private_key.secret_string)
    },
    brandguide_nrg_com = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_sitecore_brandguide_nrg_com_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_sitecore_brandguide_nrg_com_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_sitecore_brandguide_nrg_com_ssl_cert_private_key.secret_string)
    },
    brand_greenmountain_com = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_private_key.secret_string)
    }
  }

  # Domain name for Solr cluster used to create ACM records and assign to load balancer
  sitecore_solr_domain = "sitecore-solr"

  # App security group ingress map used to dynamically build security group rules
  sitecore_alb_security_group_map = {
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

  active_directory = {
    wsus_ad_group = "WSUS-SERVERS-AWS-SG"
    laps_ad_group = "LAPS-servers"
  }

  # Settings for FSx File Share volume
  fsx_file_share = {
    automatic_backup_retention_days = 7
    # copy_tags_to_backups              = true
    copy_tags_to_backups              = false
    daily_automatic_backup_start_time = "06:30"
    deployment_type                   = "MULTI_AZ_1"
    storage_capacity                  = 32
    storage_type                      = "SSD"
    throughput_capacity               = 32
    weekly_maintenance_start_time     = "7:10:00"
  }

  # # Get AWS AD Service Account username/password from Secrets Manager to reference in FSx Shared Filesystem setup and domain join
  secret_manager_aws_ad_service_account_credentials = jsondecode(
    data.aws_secretsmanager_secret_version.nrg_aws_ad_svc_acct.secret_string
  )

  # Sitecore Standalone Image AMIs used to create AMIs for each environment. These are only used in the following terraform:
  # sitecore-content-delivery-standalone-image.tf
  # sitecore-content-manager-standalone-image.tf  *** NOT CURRENTLY USED, CREATE IF NEEDED ***
  sitecore_standalone_image_ami = {
    delivery = "ami-0232291548b037070"
    manager  = "ami-0daa6cfecbf3f113b"
  }

  # Config values for Web Load balanced auto-scaled group
  sitecore_content_delivery_autoscale_config = {
    ami                     = "ami-094f360bec3ab6eb1"
    hostname_prefix         = "wntsitecdp"
    availability_zone_count = 2
    instance_count          = 2
    max_size                = 2
    instance_type           = "c5.xlarge"
    keypair_name            = "nrg-prod-sitecore-app"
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
    ami                     = "ami-0daa6cfecbf3f113b"
    hostname                = "wntsitecrcmp01"
    cm1_ip_az1              = "10.116.128.36"
    availability_zone_count = 2
    instance_count          = 1
    max_size                = 1
    instance_type           = "c5.large"
    keypair_name            = "nrg-prod-sitecore-app"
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
    ami                   = "ami-0c208d0f228746d70"
    hostname              = "wntsitecrpnp01"
    ip_az1                = "10.116.128.37"
    availability_zone     = ["us-east-1a"]
    instance_count        = 1
    max_size              = 1
    instance_type         = "c5.xlarge"
    keypair_name          = "nrg-prod-sitecore-app"
    root_volume_size      = 60
    encrypt_ebs           = true
    detailed_monitoring   = true
    asg_health_check_type = "EC2"
  }

  sitecore_utility_node_autoscale_config = {
    ami                   = "ami-0c59e48184fea67f3"
    hostname              = "wntsitecrutp01"
    ip_az1                = "10.116.128.38"
    availability_zone     = ["us-east-1a"]
    instance_count        = 1
    max_size              = 1
    instance_type         = "c5.large"
    keypair_name          = "nrg-prod-sitecore-app"
    root_volume_size      = 60
    encrypt_ebs           = true
    detailed_monitoring   = true
    asg_health_check_type = "EC2"
  }

  resolved_app_tier_ami_owners = compact(concat(tolist(["self", "amazon", "aws-marketplace", "microsoft"]), tolist([local.aws_account_id.nrg_prod])))

  rds_sitecore = {
    prod = {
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
    prod = {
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
    prod = [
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
    prod = [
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
    prod = {
      availability_zone_count = 1
      engine                  = "redis"
      engine_version          = "7.x"
      maintenance_window      = "Sun:02:00-Sun:04:00"
      node_type               = "cache.t3.medium"
      parameter_group         = "default.redis7"
      port                    = 6379
    }
  }

  zookeeper_autoscale_config = {
    ami                     = "ami-00208cf1a1ccf9f7d"
    availability_zone_count = 3
    zookeeper1_ip_az1       = "10.116.128.68"
    zookeeper2_ip_az2       = "10.116.144.68"
    zookeeper3_ip_az3       = "10.116.160.68"
    desired_capacity        = 1
    instance_count          = 1
    min_size                = 1
    max_size                = 1
    instance_type           = "c5.large"
    keypair_name            = "nrg-prod-sitecore-app"
    root_volume_size        = 8
    encrypt_ebs             = true
    detailed_monitoring     = true
    asg_health_check_type   = "EC2"
  }

  # Solr autoscale settings
  solr_autoscale_config = {
    ami                     = "ami-095f4fb2bfaa4bbf5"
    availability_zone_count = 3
    desired_capacity        = 3
    instance_count          = 3
    min_size                = 3
    max_size                = 3
    instance_type           = "c5.large"
    keypair_name            = "nrg-prod-sitecore-app"
    root_volume_size        = 50
    encrypt_ebs             = true
    detailed_monitoring     = true
    asg_health_check_type   = "EC2"
    target_type             = "instance"
    health_check_interval   = 30
    health_check_path       = "/solr"
    ssl_policy              = "ELBSecurityPolicy-2016-08"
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

  lambda_actions = [
    "lambda:InvokeFunction"
  ]
}
