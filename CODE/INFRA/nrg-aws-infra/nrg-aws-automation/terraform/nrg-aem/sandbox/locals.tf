locals {
  aws_account_id = {
    nrg_sandbox = "584304440172"
    nrg_dev     = "637526694717"
    nrg-shared-tooling-dev = "683617076577"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Web-AWS-AEM"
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
  common_name_prefix = "${local.project}-${local.environment}"

  root_domain        = "nrgdigitalawscloud.com"
  zone_prefix        = replace(local.account, "_", "-")
  environment        = "sb"
  api_gw_domain_name = "${local.project}-api"

  company = "nrg"
  brand   = "nrg"
  project = "aem"
  account = "nrg_sandbox"

  nrg_network_cidr = "10.0.0.0/8"

  # Config values for NRG sandbox AEM KMS Key
  nrg_sandbox_aem_kms = {
    key_usage                = "ENCRYPT_DECRYPT"
    customer_master_key_spec = "SYMMETRIC_DEFAULT"
    deletion_window_in_days  = 30
    is_enabled               = true
    enable_key_rotation      = false
  }

# Get references to custom header details from secrets manager
  nrg_aem_pb_custom_header_kv = nonsensitive(data.aws_secretsmanager_secret_version.aem_pb_custom_header_secret_version.secret_string)
# Get references to Dynatrace Api Token to set in cloud-init
  dynatrace_digital_api_token = nonsensitive(data.aws_secretsmanager_secret_version.dynatrace_digital_api_token_secret_version.secret_string)


  dynatrace_oneagent_config = {    
    network_zone        = "nrg-digital-aws-network-zone" // Make sure this value matches with one specified in the installtion url below
    host_group          = "AWS-SANDBOX"  
    installation_script = "Dynatrace-OneAgent-Linux-x86-latest.sh"    
    api_token           = local.dynatrace_digital_api_token
    dt_ca_cert_url      = "https://ca.dynatrace.com/dt-root.cert.pem"                       
  }



  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

  log_delivery_group = "http://acs.amazonaws.com/groups/s3/LogDelivery"

  resolved_app_tier_ami_owners = compact(concat(tolist(["self", "amazon", "aws-marketplace", "microsoft"]), tolist([local.aws_account_id.nrg_sandbox]), tolist([local.aws_account_id.nrg_dev]), tolist([local.aws_account_id.nrg-shared-tooling-dev])))

  # List of AEM managed domains (Public/Internet facing) used to create ACM records and assign to load balancer
  # for default internal certs used for testing
  aem_public_domains = [
    "reliant-www",
    "reliant-content",
    "de-canada-www",
    "de-canada-content",
    "de-www",
    "de-content"
  ]

  # Map of external SSL certificates used to import into ACM to create certs. These certs are stored in the nrg-shared-network AWS account in the nrg-shared-wintel project
  external_ssl_certs = {
    aem_reliant_www_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_reliant_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_reliant_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_reliant_www_ssl_cert_private_key.secret_string)
    },
    aem_reliant_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_reliant_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_reliant_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_reliant_content_ssl_cert_private_key.secret_string)
    }
    aem_de_canada_www_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_de_canada_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_de_canada_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_de_canada_www_ssl_cert_private_key.secret_string)
    },
    aem_de_canada_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_de_canada_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_de_canada_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_de_canada_content_ssl_cert_private_key.secret_string)
    },
    aem_de_www_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_de_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_de_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_de_www_ssl_cert_private_key.secret_string)
    },
    aem_de_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_de_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_de_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_premium_de_content_ssl_cert_private_key.secret_string)
    }
  }

  # SSSD Config attributes for enabling Single Sign-On w/ Active Directory using LDAP
  sssd_global_config = {
    domains                   = "nrgenergy.com,retail.nrgenergy.com"
    ldap_default_authtok      = local.secret_manager_aws_ad_ldap_service_account_credentials.ldap_authtok
    ldap_default_authtok_type = "obfuscated_password"
    ldap_default_bind_dn      = "${local.secret_manager_aws_ad_ldap_service_account_credentials.username}@nrg.com"
    ldap_search_base          = "dc=nrgenergy,dc=com"
    simple_allow_groups       = "NRG-DEV-AEM-LOCAL-DEVELOPERS-SG, NRG-DEV-AEM-LOCAL-POWERUSER-SG, NRG-DEV-AEM-LOCAL-ADMINS-SG"
     tls_cacertdir             = "/etc/pki/tls"
    tls_reqcert               = "demand"
    nrgenergy = {
      domain              = "nrgenergy.com"
      ldap_search_base    = "dc=nrgenergy,dc=com"
      simple_allow_groups = "NRG-DEV-AEM-LOCAL-DEVELOPERS-SG, NRG-DEV-AEM-LOCAL-POWERUSER-SG, NRG-DEV-AEM-LOCAL-ADMINS-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG"
    },
    retail = {
      domain              = "retail.nrgenergy.com"
      ldap_search_base    = "dc=retail,dc=nrgenergy,dc=com"
      simple_allow_groups = "NRG-DEV-AEM-LOCAL-DEVELOPERS-RETAIL-SG, NRG-DEV-AEM-LOCAL-POWERUSER-RETAIL-SG, NRG-DEV-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }

  # Variables for Software installation
  httpd_directory        = "/etc/httpd"
  download_directory     = "/opt/software"
  logs_directory         = "${local.download_directory}/logs"
  httpd_logs_directory   = "${local.httpd_directory}/logs"
  httpd_docroot_base_dir = "/var/www/html/content"
  httpd_docroot_dirs     = ["${local.httpd_docroot_base_dir}/reliant", "${local.httpd_docroot_base_dir}/direct-energy-ca"]
  aem_software_directory = "${local.download_directory}/aem/packages"

  aem_software_s3_bucket = data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.s3_sam_bucket_id
  s3_aem_software_path   = "aem/premium-brand/software"
  # folder for dispatcher configs
  s3_aem_sandbox_www_dispatcher_config_path = "aem/premium-brand/sandbox/www-dispatcher"
  s3_aem_sandbox_dispatcher_module_path     = "aem/premium-brand/sandbox/dispatcher-module"
  aem_dispatcher_module_name                = "dispatcher-apache2.4-4.3.7.so"

  bucket_object_ownership = "BucketOwnerPreferred"

  s3_reliant_ops_config_folder_sandbox    = "reliant/sandbox"
  s3_de_canada_ops_config_folder_sandbox  = "de-canada/sandbox"
  s3_de_ops_config_folder_sandbox         = "de/sandbox"

  # Get references to AEM license key to set in cloud-init
  non_prod_license_key = nonsensitive(data.aws_secretsmanager_secret_version.nrg_sandbox_aem_non_prod_license_secret_version.secret_string)

  aem_configs = {
    aem_jvm_startup_wait_time       = 120
    aem_startup_counter_timeout     = 20
    aem_startup_sleep_time_interval = 15
    username                        = "admin"
    password                        = "admin"
    license_filename                = "license.properties"
    author_port                     = 4502
    publisher_port                  = 4503
    package_check_uri               = "crx/packmgr/service.jsp?cmd=ls"
    package_upload_base_uri         = "crx/packmgr/service.jsp"
    package_install_base_uri        = "crx/packmgr/service/.json/etc/packages"
    bundle_base_uri                 = "system/console/bundles"
    actions = {
      package = {
        install = {
          form_data = {
            cmd = "install"
          }
        },
        upload = {
          form_data = {
            cmd     = "upload"
            force   = "true"
            package = ""
          }
        }
      },
      bundle = {
        install = {
          form_data = {
            action           = "install"
            bundlestartlevel = "20"
            bundlefile       = ""
          }
        },
        start = {
          form_data = {
            action = "start"
          }
        }
      }
    }
  }

  aws_cli_config = {
    awscli_url      = "awscli.amazonaws.com"
    awscli_filename = "awscli-exe-linux-x86_64.zip"
  }

  # Get AWS AD Service Account username/password from Secrets Manager to reference in SSSD setup for single sign-on
  secret_manager_aws_ad_ldap_service_account_credentials = jsondecode(
    data.aws_secretsmanager_secret_version.aws_ad_ldap_svc_acct_secret_version.secret_string
  )

  nrg_ad_root_ca_secret = nonsensitive(data.aws_secretsmanager_secret_version.nrg_ad_root_ca_secret.secret_string)

  # AEM Base Image AMIs used to create AMIs for each environment. These are only used in the following terraform:
  # author-dispatcher-base-image.tf
  # author-publisher-base-image.tf
  aem_base_image_ami = {
    dispatcher = "ami-0a78ae98413ff6d65"
    publisher  = "ami-0d0ab7581d879e2f1"
  }

  # AEM Author Dispatcher autoscale settings
  #
  # Note: The Target Group deregistration_delay value needs to be determined for Stage/Prod.
  #       AWS Default is 300
  #
  aem_author_dispatcher = {
    hostname    = "linawaemwbsb01"
    webops_user = "webops"
    autoscale_config = {
      ami                     = "ami-08f4db74357b30002"
      availability_zone_count = 2
      deregistration_delay    = 150
      desired_capacity        = 1
      min_size                = 1
      max_size                = 1
      instance_type           = "m5.xlarge"
      keypair_name            = "nrg-sandbox-aem-app"
      root_volume_size        = 126
      encrypt_ebs             = true
      detailed_monitoring     = true
      asg_health_check_type   = "EC2"
      web_port_http           = 80
      web_port_https          = 443
      target_type             = "instance"
      health_check_interval   = 30
      health_check_path       = "/apps/heartbeat/heartbeat.html"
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
    }
  }

  # AEM WWW Dispatcher autoscale settings
  #
  # Note: The Target Group deregistration_delay value needs to be determined for Stage/Prod.
  #       AWS Default is 300
  #
  aem_www_dispatcher = {
    hostname_www1_az1 = "linawaemwbsb02"
    hostname_www2_az2 = "linawaemwbsb03"
    webops_user       = "webops"
    autoscale_config = {
      ami                     = "ami-08f4db74357b30002"
      availability_zone_count = 2
      deregistration_delay    = 150
      desired_capacity        = 1
      min_size                = 1
      max_size                = 1
      instance_type           = "m5.xlarge"
      keypair_name            = "nrg-sandbox-aem-app"
      root_volume_size        = 126
      encrypt_ebs             = true
      detailed_monitoring     = true
      asg_health_check_type   = "EC2"
      web_port_http           = 80
      web_port_https          = 443
      target_type             = "instance"
      health_check_interval   = 30
      health_check_path       = "/apps/heartbeat/heartbeat.html"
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
    }
  }

  # AEM Author Publisher autoscale settings.
  aem_author_publisher = {
    aem_port = 4502
    aem_user = "aem"
    base_dir = "/opt/aem/aem-author"
    hostname = "linawaemapsb01"
    autoscale_config = {
      ami                   = "ami-0fe950a4e1b598dfb"
      desired_capacity      = 1
      min_size              = 1
      max_size              = 1
      instance_type         = "m5.2xlarge"
      keypair_name          = "nrg-sandbox-aem-app"
      root_volume_size      = 252
      encrypt_ebs           = true
      detailed_monitoring   = true
      asg_health_check_type = "EC2"
    },
    aem_start_parameters = {
      cq_file_size_limit = 8192
      cq_port            = 4502
      cq_run_mode        = "author,crx3tar-nofds,dev,pb"
      max_heap_size      = 12288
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
    }
  }

  # AEM WWW Publisher autoscale settings 
  aem_www_publisher = {
    aem_port          = 4503
    aem_user          = "aem"
    base_dir          = "/opt/aem/aem-publisher"
    hostname_pub1_az1 = "linawaemapsb02"
    hostname_pub2_az2 = "linawaemapsb03"
    autoscale_config = {
      ami                   = "ami-0c9f7574eea604864"
      desired_capacity      = 1
      min_size              = 1
      max_size              = 1
      instance_type         = "m5.2xlarge"
      keypair_name          = "nrg-sandbox-aem-app"
      root_volume_size      = 252
      encrypt_ebs           = true
      detailed_monitoring   = true
      asg_health_check_type = "EC2"
    },
    aem_start_parameters = {
      max_heap_size      = 12288
      cq_file_size_limit = 8192
      cq_port            = 4503
      cq_run_mode        = "publish,crx3tar-nofds,dev,pb"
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
    }
  }

  aem_utility_server = {
    hostname = "linawaemutsb01"
    ado_config = {
      ado_agent_fqdn          = "download.agent.dev.azure.com"
      ado_agent_version       = "4.261.0"
      ado_agent_filename_base = "vsts-agent-linux-x64"
      ado_agent_dir_prefix    = "azure-agent"
      ado_agent_count         = 2
      ado_base_dir            = "/opt"
      ado_user                = "webops"
      ado_pat_token           = data.aws_secretsmanager_secret_version.nrg_digital_it_ado_pat_token_secret_version.secret_string
      ado_agent_pool          = "DIGITAL-AEM-AWS-CD-SANDBOX"
      ado_url                 = "dev.azure.com"
      ado_organization        = "digital-it-apps"
    },
    autoscale_config = {
      ami                   = "ami-02fd73420c5c252fe"
      asg_health_check_type = "EC2"
      availability_zone     = ["us-east-1a"]
      desired_capacity      = 1
      detailed_monitoring   = true
      encrypt_ebs           = true
      instance_type         = "t2.medium"
      keypair_name          = "nrg-sandbox-aem-app"
      min_size              = 1
      max_size              = 1
      root_volume_size      = 60
    },
    maven_config = {
      maven_fqdn          = "archive.apache.org"
      maven_download_uri  = "dist/maven/maven-3"
      maven_version       = "3.8.3"
      maven_filename_base = "apache-maven"
      maven_base_dir      = "/opt"
      manen_user          = "webops"
    },
    sssd_config = {
      nrgenergy = {
        simple_allow_groups = "NRG-DIGITAL-DEVOPS-SG, NRG-DIGITAL-DEVOPS-ADMIN-SG"
      },
      retail = {
        simple_allow_groups = "NRG-DIGITAL-DEVOPS-RETAIL-SG, NRG-DIGITAL-DEVOPS-ADMIN-RETAIL-SG"
      }
    },
    sudo_groups = {
      power_user = "NRG-DIGITAL-DEVOPS-SG, NRG-DIGITAL-DEVOPS-ADMIN-SG, NRG-DIGITAL-DEVOPS-RETAIL-SG, NRG-DIGITAL-DEVOPS-ADMIN-RETAIL-SG"
      admin_user = "NRG-DEV-AEM-LOCAL-ADMINS-SG, NRG-DEV-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }

  # App security group ingress map used to dynamically build security group rules.
  aem_dmz_alb_security_group_map = {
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

  # Solr security group ingress map
  aem_app_security_group_map = {
    ssh = {
      port     = 22
      protocol = "tcp"
    },
    http = {
      port        = 80
      protocol    = "tcp"
      description = "Allow HTTP traffic"
    }
    http_aem_pub = {
      port        = 4503
      protocol    = "tcp"
      description = "Allow HTTP traffic"
    },
    http_aem_disp = {
      port        = 4502
      protocol    = "tcp"
      description = "Allow HTTP traffic"
    }
  }

  # Settings used to define custom IAM policies for application specific service accounts

  # Settings used to define custom IAM policies for application specific service accounts
  environment_account_managed_policies = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole"
  ]

  # Used in Cross-Account-Role module
  policy_type = "Service"

  autoscalegroup_lifecycle_actions = [
    "autoscaling:CompleteLifecycleAction"
  ]

  autoscalegroup_manage_actions = [
    "autoscaling:EnterStandBy",
    "autoscaling:ExitStandBy",
    "autoscaling:UpdateAutoScalingGroup"
  ]

  autoscalegroup_read_actions = [
    "autoscaling:DescribeAutoScalingGroups",
    "autoscaling:DescribeAutoScalingInstances",
    "autoscaling:DescribeScalingActivities"
  ]

  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:DescribeLogStreams",
    "logs:PutLogEvents"
  ]

  ec2_read_actions = [
    "ec2:DescribeAddresses",
    "ec2:DescribeInstances",
    "ec2:DescribeTags",
    "ec2:ReportInstanceStatus"
  ]

  ec2_manage_actions = [
    "ec2:CreateTags",
    "ec2:CreateSnapshot",
    "ec2:CreateImage"
  ]

  backup_manage_actions = [
    "backup:ListBackupPlans",
    "backup:CreateBackupSelection",
    "backup:ListBackupSelections",
    "backup:DeleteBackupSelection"
  ]

  iam_pass_role_actions = [
    "iam:PassRole"
  ]

  kms_full_access = [
    "kms:*"
  ]

  kms_actions = [
    "kms:Describe*",
    "kms:GenerateDataKey",
    "kms:Decrypt"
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

  route53_read_actions = [
    "route53:ListHostedZones",
    "route53:ListHostedZonesByName"
  ]

  route53_manage_actions = [
    "route53:ChangeResourceRecordSets",
    "route53:GetHostedZone"
  ]

  s3_read_actions = [
    "s3:Get*"
  ]

  s3_list_bucket = [
    "s3:ListBucket",
    "s3:ListBucketMultipartUploads"
  ]

  s3_write_actions = [
    "s3:DeleteObject*",
    "s3:PutObject*"
  ]

  ssm_read_actions = [
    "ssm:DescribeParameters",
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:GetParametersByPath"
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

  sns_topic_actions = [
    "sns:ListSubscriptionsByTopic",
    "sns:Subscribe",
    "sns:Publish"
  ]

  # AEM Backup values
  aem_backup_retention_days = 14
  aws_s3_backup_policy_name = "AWSBackupServiceRolePolicyForS3Backup"
  aws_backup_policy_name = "AWSBackupServiceRolePolicyForBackup"
  aws_s3_backup_restore_policy_name = "AWSBackupServiceRolePolicyForS3Restore"
  aws_backup_restore_policy_name = "service-role/AWSBackupServiceRolePolicyForRestores"
  aem_author_instances_for_backup = [
    "${local.common_name_prefix}-author-publisher-instance",
    "${local.common_name_prefix}-author-dispatcher-instance"
  ]
  aem_www_instances_for_backup = [
    "${local.common_name_prefix}-www1-publisher-instance",
    "${local.common_name_prefix}-www1-dispatcher-instance"
  ]
  aem_author_backup_schedule = "cron(0 8 * * ? *)" //8am UTC, 2am CST
  aem_www_backup_schedule = "cron(0 7 * * ? *)" //7am UTC, 1am CST
  aem_s3_backup_schedule = "cron(0 7 * * ? *)" //7am UTC, 1am CST
  aem_pb_author_backup_assignments_schedule = "cron(45 7 * * ? *)" //7:45am UTC, 1:45am CST
  aem_pb_www_backup_assignments_schedule = "cron(45 6 * * ? *)" //6:45am UTC, 12:45am CST
  backup_vault_events = ["BACKUP_JOB_COMPLETED", "S3_BACKUP_OBJECT_FAILED", "RESTORE_JOB_COMPLETED", "S3_RESTORE_OBJECT_FAILED"]
  aem_backup_notifications_emails = ["spatel1@nrg.com", "Sreedhar.Sundaram@nrg.com", "NULTHI1@nrg.com", "Harald.Hoffelinck@nrg.com", "NRGDigitalIT-Platform@nrg.com","nicholas.wetmore2@nrg.com"]

####################
# AWS ACM 
####################

acm_certificates = {

  sb_content_reliant = {
    domain = "sb-content.reliant.com"
  }

  sb_www_reliant = {
    domain = "sb-www.reliant.com"
  }

  sb_www_directenergy = {
    domain = "sb-www.directenergy.com"
  }

  sb_content_directenergy_ca = {
    domain = "sb-content.directenergy.ca"
  }
  sb_content_directenergy = {
    domain = "sb-content.directenergy.com"
  }
  sb_www_directenergy_ca = {
    domain = "sb-www.directenergy.ca"
  }
}

}
