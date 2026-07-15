locals {
  aws_account_id = {
    nrg_prod = "696972039301"
    nrg_dev  = "637526694717"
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
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  root_domain        = "nrgdigitalawscloud.com"
  zone_prefix        = replace(local.account, "_", "-")
  environment        = "prod"
  api_gw_domain_name = "${local.project}-api"

  company = "nrg"
  brand   = "nrg"
  project = "aem"
  account = "nrg_prod"

  csi_domain_name    = "${local.project}-csi.${local.zone_prefix}.${local.root_domain}"

  nrg_network_cidr = "10.0.0.0/8"

  # Config values for NRG PROD AEM KMS Key
  nrg_prod_aem_kms = {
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
    host_group          = "AWS-PROD"
    installation_script = "Dynatrace-OneAgent-Linux-x86-latest.sh"
    api_token           = local.dynatrace_digital_api_token
    dt_ca_cert_url      = "https://ca.dynatrace.com/dt-root.cert.pem"
  }


  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

  log_delivery_group = "http://acs.amazonaws.com/groups/s3/LogDelivery"

  resolved_app_tier_ami_owners = compact(concat(tolist(["self", "amazon", "aws-marketplace", "microsoft"]), tolist([local.aws_account_id.nrg_prod]), tolist([local.aws_account_id.nrg_dev]), tolist([local.aws_account_id.nrg_shared_tooling_prod])))

  # List of AEM managed domains (Public/Internet facing) used to create ACM records and assign to load balancer
  # for default internal certs used for testing
  aem_public_domains = [
    "reliant-www",
    "reliant-content",
    "de-canada-www",
    "de-canada-content",
    "de-www",
    "de-content",
    "de-canada-business"   
  ]

  aem_prelive_domains = [
    "reliant-prelive-www",
    "reliant-prelive-content",
    "de-canada-prelive-www",
    "de-canada-prelive-content",
    "de-prelive-www",
    "de-prelive-content",
    "de-canada-prelive-bussiness"       
  ]

  # Map of external SSL certificates used to import into ACM to create certs. These certs are stored in the nrg-shared-network AWS account in the nrg-shared-wintel project
  external_ssl_certs = {
    aem_reliant_www_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_reliant_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_reliant_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_reliant_www_ssl_cert_private_key.secret_string)
    },
    aem_reliant_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_reliant_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_reliant_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_reliant_content_ssl_cert_private_key.secret_string)
    },
    aem_reliant_prelive_www_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_reliant_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_reliant_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_reliant_www_ssl_cert_private_key.secret_string)
    },
    aem_reliant_prelive_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_reliant_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_reliant_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_reliant_content_ssl_cert_private_key.secret_string)
    },
    aem_de_canada_www_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_canada_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_canada_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_canada_www_ssl_cert_private_key.secret_string)
    },
    aem_de_canada_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_canada_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_canada_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_canada_content_ssl_cert_private_key.secret_string)
    },
    aem_de_canada_prelive_www_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_canada_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_canada_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_canada_www_ssl_cert_private_key.secret_string)
    },
    aem_de_canada_prelive_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_canada_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_canada_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_canada_content_ssl_cert_private_key.secret_string)
    },
    aem_de_www_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_www_ssl_cert_private_key.secret_string)
    },
    aem_de_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_content_ssl_cert_private_key.secret_string)
    },
    aem_de_prelive_www_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_www_ssl_cert_private_key.secret_string)
    },
    aem_de_prelive_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_content_ssl_cert_private_key.secret_string)
    },
    aem_csi_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_csi_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_csi_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_csi_ssl_cert_private_key.secret_string)
    },
    aem_nrgassets_prelive_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_nrgassets_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_nrgassets_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_nrgassets_ssl_cert_private_key.secret_string)
    },

     aem_de_canada_prelive_business_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_canada_business_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_canada_business_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_de_canada_business_ssl_cert_private_key.secret_string)                                                                             
    },
     aem_de_canada_business_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_canada_business_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_canada_business_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_premium_de_canada_business_ssl_cert_private_key.secret_string)                                                                             
    },    
    aem_nrg_www_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_nrg_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_nrg_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_aem_premium_nrg_www_ssl_cert_private_key.secret_string)
    }
  }

  # SSSD Config attributes for enabling Single Sign-On w/ Active Directory using LDAP
  sssd_global_config = {
    domains                   = "nrgenergy.com,retail.nrgenergy.com"
    ldap_default_authtok      = local.secret_manager_aws_ad_ldap_service_account_credentials.ldap_authtok
    ldap_default_authtok_type = "obfuscated_password"
    ldap_default_bind_dn      = "${local.secret_manager_aws_ad_ldap_service_account_credentials.username}@nrg.com"
    ldap_search_base          = "dc=nrgenergy,dc=com"
    simple_allow_groups       = "NRG-PROD-AEM-LOCAL-DEVELOPERS-SG, NRG-PROD-AEM-LOCAL-POWERUSER-SG, NRG-PROD-AEM-LOCAL-ADMINS-SG"
    tls_cacertdir             = "/etc/pki/tls"
    tls_reqcert               = "demand"

    nrgenergy = {
      domain              = "nrgenergy.com"
      ldap_search_base    = "dc=nrgenergy,dc=com"
      simple_allow_groups = "NRG-PROD-AEM-LOCAL-DEVELOPERS-SG, NRG-PROD-AEM-LOCAL-POWERUSER-SG, NRG-PROD-AEM-LOCAL-ADMINS-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG"
    },
    retail = {
      domain              = "retail.nrgenergy.com"
      ldap_search_base    = "dc=retail,dc=nrgenergy,dc=com"
      simple_allow_groups = "NRG-PROD-AEM-LOCAL-DEVELOPERS-RETAIL-SG, NRG-PROD-AEM-LOCAL-POWERUSER-RETAIL-SG, NRG-PROD-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }

  # Variables for Software installation
  download_directory     = "/opt/software"
  httpd_directory        = "/etc/httpd"
  httpd_logs_directory   = "${local.httpd_directory}/logs"
  httpd_docroot_base_dir = "/var/www/html/content"
  httpd_docroot_dirs     = ["${local.httpd_docroot_base_dir}/reliant", "${local.httpd_docroot_base_dir}/direct-energy-ca"]
  logs_directory         = "${local.download_directory}/logs"
  aem_software_directory = "${local.download_directory}/aem/packages"

  aem_software_s3_bucket = data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.s3_sam_bucket_id
  s3_aem_software_path   = "aem/premium-brand/software"

  # folder for dispatcher configs
  s3_aem_prelive_www_dispatcher_config_path = "aem/premium-brand/prelive/www-dispatcher"
  s3_aem_prod_www_dispatcher_config_path    = "aem/premium-brand/prod/www-dispatcher"
  s3_aem_prelive_dispatcher_module_path     = "aem/premium-brand/prelive/dispatcher-module"
  s3_aem_prod_dispatcher_module_path        = "aem/premium-brand/prod/dispatcher-module"
  aem_dispatcher_module_name                = "dispatcher-apache2.4-4.3.7.so"

  #################### OPS S3 key name
  # For S3 bucket defined in nrg_prod_digital_ops_assets = awu1-s3-prod-nrg-aem-digital-ops-assets
  # Declare "key" name (a.k.a s3 directory or folder) in format aem-brand/env
  # This key(/folder) will host operations configuration files like vanities, redirects, mainteanance block etc...
  ####################
  s3_reliant_ops_config_folder_prelive = "reliant/prelive"
  s3_reliant_ops_config_folder_prod    = "reliant/prod"

  s3_de_canada_ops_config_folder_prelive = "de-canada/prelive"
  s3_de_canada_ops_config_folder_prod    = "de-canada/prod"

  s3_de_ops_config_folder_prelive = "de/prelive"
  s3_de_ops_config_folder_prod    = "de/prod"

  s3_csi_ops_config_folder_prod = "csi/prod"

  s3_nrgassets_ops_config_folder_prelive = "nrgassets/prelive"
  s3_nrgassets_ops_config_folder_prod    = "nrgassets/prod"

  s3_de_canada_business_config_folder_prelive = "de-canada-business/prelive"
  s3_de_canada_business_config_folder_prod = "de-canada-business/prod"

   s3_nrg_com_ops_config_folder_prelive = "nrg-com/prelive"

  # Get references to AEM license key to set in cloud-init
  non_prod_license_key = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_non_prod_license_secret_version.secret_string)
  prod_license_key     = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prod_aem_prod_license_secret_version.secret_string)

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
    publisher  = "ami-08fde88926f71ea99"
  }

  # AEM Author Dispatcher autoscale settings
  aem_author_dispatcher = {
    hostname    = "linawaemwbp01"
    webops_user = "webops"
    autoscale_config = {
      ami                     = "ami-0ffd9df33e7eabd7c"
      availability_zone_count = 2
      deregistration_delay    = 150
      desired_capacity        = 1
      min_size                = 1
      max_size                = 1
      instance_type           = "m5.xlarge"
      keypair_name            = "nrg-prod-aem-app"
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
      power_user = "NRG-PROD-AEM-LOCAL-POWERUSER-SG, NRG-PROD-AEM-LOCAL-POWERUSER-RETAIL-SG"
      admin_user = "NRG-PROD-AEM-LOCAL-ADMINS-SG, NRG-PROD-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }

  # AEM WWW Dispatcher autoscale settings
  aem_www_dispatcher = {
    hostname_www1_az1 = "linawaemwbp02"
    hostname_www2_az1 = "linawaemwbp03"
    hostname_www3_az2 = "linawaemwbp04"
    hostname_www4_az2 = "linawaemwbp05"

    webops_user = "webops"
    autoscale_config = {
      ami                     = "ami-0ffd9df33e7eabd7c"
      # ami                     = "ami-087bf04b9596d7667"
      availability_zone_count = 2
      deregistration_delay    = 150
      desired_capacity        = 1
      min_size                = 1
      max_size                = 1
      instance_type           = "m5.xlarge"
      keypair_name            = "nrg-prod-aem-app"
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
      power_user = "NRG-PROD-AEM-LOCAL-POWERUSER-SG, NRG-PROD-AEM-LOCAL-POWERUSER-RETAIL-SG"
      admin_user = "NRG-PROD-AEM-LOCAL-ADMINS-SG, NRG-PROD-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }

  # AEM WWW Dispatcher autoscale settings
  aem_prelive_www_dispatcher = {
    hostname_www1_az1 = "linawaemwbq01"
    hostname_www2_az2 = "linawaemwbq02"

    webops_user = "webops"
    autoscale_config = {
      ami                     = "ami-0ffd9df33e7eabd7c"
      availability_zone_count = 2
      deregistration_delay    = 150
      desired_capacity        = 1
      min_size                = 1
      max_size                = 1
      instance_type           = "m5.xlarge"
      keypair_name            = "nrg-prod-aem-app"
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
      power_user = "NRG-PROD-AEM-LOCAL-POWERUSER-SG, NRG-PROD-AEM-LOCAL-POWERUSER-RETAIL-SG"
      admin_user = "NRG-PROD-AEM-LOCAL-ADMINS-SG, NRG-PROD-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }


  # AEM Author Publisher autoscale settings
  aem_author_publisher = {
    aem_port = 4502
    aem_user = "aem"
    base_dir = "/opt/aem/aem-author"
    hostname = "linawaemapp01"
    autoscale_config = {
      ami                   = "ami-0c6d68415d6dad86d"
      desired_capacity      = 1
      min_size              = 1
      max_size              = 1
      instance_type         = "m5.2xlarge"
      keypair_name          = "nrg-prod-aem-app"
      root_volume_size      = 352
      encrypt_ebs           = true
      detailed_monitoring   = true
      asg_health_check_type = "EC2"
    },
    aem_start_parameters = {
      cq_file_size_limit = 8192
      cq_port            = 4502
      cq_run_mode        = "author,crx3tar-nofds,nosamplecontent,prod,pb"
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
      power_user = "NRG-PROD-AEM-LOCAL-POWERUSER-SG, NRG-PROD-AEM-LOCAL-POWERUSER-RETAIL-SG"
      admin_user = "NRG-PROD-AEM-LOCAL-ADMINS-SG, NRG-PROD-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }

  # AEM WWW Publisher autoscale settings
  aem_www_publisher = {
    aem_port          = 4503
    aem_user          = "aem"
    base_dir          = "/opt/aem/aem-publisher"
    hostname_pub1_az1 = "linawaemapp02"
    hostname_pub2_az1 = "linawaemapp03"
    hostname_pub3_az2 = "linawaemapp04"
    hostname_pub4_az2 = "linawaemapp05"
    autoscale_config = {
      ami                   = "ami-0af4880272fd107ca"
      desired_capacity      = 1
      min_size              = 1
      max_size              = 1
      instance_type         = "m5.2xlarge"
      keypair_name          = "nrg-prod-aem-app"
      root_volume_size      = 452
      encrypt_ebs           = true
      detailed_monitoring   = true
      asg_health_check_type = "EC2"
    },
    aem_start_parameters = {
      max_heap_size      = 12288
      cq_file_size_limit = 8192
      cq_port            = 4503
      cq_run_mode        = "publish,crx3tar-nofds,nosamplecontent,prod,pb"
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
      power_user = "NRG-PROD-AEM-LOCAL-POWERUSER-SG, NRG-PROD-AEM-LOCAL-POWERUSER-RETAIL-SG"
      admin_user = "NRG-PROD-AEM-LOCAL-ADMINS-SG, NRG-PROD-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }

  # AEM WWW Prelive Publisher autoscale settings
  aem_prelive_www_publisher = {
    aem_port          = 4503
    aem_user          = "aem"
    base_dir          = "/opt/aem/aem-publisher"
    hostname_pub1_az1 = "linawaemapq01"
    hostname_pub2_az2 = "linawaemapq02"

    autoscale_config = {
      ami                   = "ami-0df9fa12e517f0003"
      desired_capacity      = 1
      min_size              = 1
      max_size              = 1
      instance_type         = "m5.2xlarge"
      keypair_name          = "nrg-prod-aem-app"
      root_volume_size      = 252
      encrypt_ebs           = true
      detailed_monitoring   = true
      asg_health_check_type = "EC2"
    },
    aem_start_parameters = {
      max_heap_size      = 12288
      cq_file_size_limit = 8192
      cq_port            = 4503
      cq_run_mode        = "publish,crx3tar-nofds,nosamplecontent,prelive,pb"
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
      power_user = "NRG-PROD-AEM-LOCAL-POWERUSER-SG, NRG-PROD-AEM-LOCAL-POWERUSER-RETAIL-SG"
      admin_user = "NRG-PROD-AEM-LOCAL-ADMINS-SG, NRG-PROD-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }

  # AEM Utility Server autoscale settings
  aem_utility_server = {
    hostname = "linawaemutp01"
    ado_config = {
      ado_agent_fqdn          = "download.agent.dev.azure.com"
      ado_agent_version       = "4.261.0"
      ado_agent_filename_base = "vsts-agent-linux-x64"
      ado_agent_dir_prefix    = "azure-agent"
      ado_agent_count         = 2
      ado_base_dir            = "/opt"
      ado_user                = "webops"
      ado_pat_token           = data.aws_secretsmanager_secret_version.nrg_digital_it_ado_pat_token_secret_version.secret_string
      ado_agent_pool          = "DIGITAL-AEM-AWS-CD-PROD"
      ado_url                 = "dev.azure.com"
      ado_organization        = "digital-it-apps"
    },
    autoscale_config = {
      ami                   = "ami-070afb9a36121f722"
      asg_health_check_type = "EC2"
      availability_zone     = ["us-east-1a"]
      desired_capacity      = 1
      detailed_monitoring   = true
      encrypt_ebs           = true
      instance_type         = "t2.medium"
      keypair_name          = "nrg-prod-aem-app"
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
        simple_allow_groups = "NRG-DIGITAL-DEVOPS-ADMIN-SG"
      },
      retail = {
        simple_allow_groups = "NRG-DIGITAL-DEVOPS-ADMIN-RETAIL-SG"
      }
    },
    sudo_groups = {
      power_user = "NRG-PROD-AEM-LOCAL-POWERUSER-SG, NRG-PROD-AEM-LOCAL-POWERUSER-RETAIL-SG, NRG-DIGITAL-DEVOPS-ADMIN-SG, NRG-DIGITAL-DEVOPS-ADMIN-RETAIL-SG"
      admin_user = "NRG-PROD-AEM-LOCAL-ADMINS-SG, NRG-PROD-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }

  # App security group ingress map used to dynamically build security group rules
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
  }

  aem_app_sec_group_map = {
    http_aem_pub = {
      port        = 4503
      protocol    = "tcp"
      description = "Allow HTTP traffic"
      agent_pools_cidr = ["10.141.222.133/32","10.141.222.140/32","10.141.222.106/32","10.141.222.107/32","10.141.220.78/32","10.141.220.83/32","10.141.220.90/32","10.141.226.104/32","10.141.226.105/32"]
    },
    http_aem_disp = {
      port        = 4502
      protocol    = "tcp"
      description = "Allow HTTP traffic"
      agent_pools_cidr = ["10.141.222.133/32","10.141.222.140/32","10.141.222.106/32","10.141.222.107/32","10.141.220.78/32","10.141.220.83/32","10.141.220.90/32","10.141.226.104/32","10.141.226.105/32"]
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
    "${local.common_name_prefix}-author-dispatcher-instance",
    "${local.common_name_prefix}-www2-dispatcher-instance",
    "${local.common_name_prefix}-www4-dispatcher-instance"
  ]
  aem_www_instances_for_backup = [
    "${local.common_name_prefix}-prelive-www1-publisher-instance",
    "${local.common_name_prefix}-prelive-www1-dispatcher-instance",
    "${local.common_name_prefix}-prelive-www2-dispatcher-instance",
    "${local.common_name_prefix}-www1-publisher-instance",
    "${local.common_name_prefix}-www1-dispatcher-instance",
    "${local.common_name_prefix}-www3-dispatcher-instance"
  ]
  aem_author_backup_schedule = "cron(0 8 * * ? *)" //8am UTC, 2am CST
  aem_www_backup_schedule = "cron(0 7 * * ? *)" //7am UTC, 1am CST
  aem_s3_backup_schedule = "cron(0 7 * * ? *)" //7am UTC, 1am CST
  aem_pb_author_backup_assignments_schedule = "cron(45 7 * * ? *)" //7:45am UTC, 1:45am CST
  aem_pb_www_backup_assignments_schedule = "cron(45 6 * * ? *)" //6:45am UTC, 12:45am CST
  backup_vault_events = ["BACKUP_JOB_COMPLETED", "S3_BACKUP_OBJECT_FAILED", "RESTORE_JOB_COMPLETED", "S3_RESTORE_OBJECT_FAILED"]
  aem_backup_notifications_emails = ["spatel1@nrg.com", "NRGDigitalIT-Platform@nrg.com"]

prelive_acm_certificates = {

  prelive1_business_directenergy_ca = {
    domain = "prelive1-business.directenergy.ca"
  }

  prelive_www_directenergy_com = {
    domain = "prelive-www.directenergy.com"
  }

  prelive_content_directenergy_com = {
    domain = "prelive-content.directenergy.com"
  }

  prelive_content_directenergy_ca = {
    domain = "prelive-content.directenergy.ca"
  }

  prelive_www_directenergy_ca = {
    domain = "prelive-www.directenergy.ca"
  }

  prelive_content_reliant = {
    domain = "prelive-content.reliant.com"
  }

  prelive_www_nrg  = {
    domain = "prelive1-www.nrg.com"
  }

  prelive_www_reliant = {
    domain = "prelive-www.reliant.com"
  }
  prelive_nrg_assets = {
    domain = "prelive-assets.nrg.com"
  }
}


  # -----------------------------
  # nrg-aem (Production)
  # -----------------------------


acm_certificates = {



  directenergy_www = {
    domain = "www.directenergy.com"
    san = [
      "directenergy.com"
    ]
  }

  directenergy_content = {
    domain = "content.directenergy.com"
  }

  directenergy_ca_www = {
    domain = "www.directenergy.ca"
    san = [
      "directenergy.ca",
      "directenergyregulatedservices.com",
      "www.directenergyregulatedservices.com"
    ]
  }

  directenergy_ca_content = {
    domain = "content.directenergy.ca"
  }

  reliant_www = {
    domain = "www.reliant.com"
    san = [
      "reliant.com"
    ]
  }

  reliant_content = {
    domain = "content.reliant.com"
  }

  csi_pb = {
    domain = "csi-pb.nrg.com"
  }


  business_directenergy_ca = {
    domain = "business.directenergy.ca"
  }

  assets_nrg = {
    domain = "assets.nrg.com"
  }

  www_nrg  = {
    domain = "www.nrg.com"
    san = [
      "nrg.com"
    ]    
  }
}
}
