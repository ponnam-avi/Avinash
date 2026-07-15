locals {
  aws_account_id = {
    nrg_stage = "225754802699"
    nrg_dev   = "637526694717"
    nrg_shared_tooling_prod = "093085101558"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  company = "nrg"
  brand   = "nrg"
  project = "aem-mb"
  environment = "stage"
  account = "nrg_stage"

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Web-AWS-AEM-MB"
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
  api_gw_domain_name = "${local.project}-api"
  csi_domain_name = "${local.project}-csi.${local.zone_prefix}.${local.root_domain}"

  nrg_network_cidr = "10.0.0.0/8"

  # Config values for NRG Stage AEM KMS Key
  nrg_stage_aem_kms = {
    key_usage                = "ENCRYPT_DECRYPT"
    customer_master_key_spec = "SYMMETRIC_DEFAULT"
    deletion_window_in_days  = 30
    is_enabled               = true
    enable_key_rotation      = false
  }

# Get references to custom header details from secrets manager
  nrg_aem_mb_custom_header_kv = nonsensitive(data.aws_secretsmanager_secret_version.aem_mb_custom_header_secret_version.secret_string)

# Get references to Dynatrace Api Token to set in cloud-init
  dynatrace_digital_api_token = nonsensitive(data.aws_secretsmanager_secret_version.dynatrace_digital_api_token_secret_version.secret_string)

  dynatrace_oneagent_config = {
    network_zone        = "nrg-digital-aws-network-zone" // Make sure this value matches with one specified in the installtion url below
    host_group          = "AWS-STAGE"
    installation_script = "Dynatrace-OneAgent-Linux-x86-latest.sh"
    api_token           = local.dynatrace_digital_api_token
    dt_ca_cert_url      = "https://ca.dynatrace.com/dt-root.cert.pem"
  }

  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

  log_delivery_group = "http://acs.amazonaws.com/groups/s3/LogDelivery"

  resolved_app_tier_ami_owners = compact(concat(tolist(["self", "amazon", "aws-marketplace", "microsoft"]), tolist([local.aws_account_id.nrg_stage]), tolist([local.aws_account_id.nrg_dev]), tolist([local.aws_account_id.nrg_shared_tooling_prod])))

  # List of AEM managed domains (Public/Internet facing) used to create ACM records and assign to load balancer
  # for default internal certs used for testing
  aem_public_domains = [
    "nrgprotects-www",
    "nrgprotects-content",
    "gme-www",
    "gme-content",
    "nrgstormcenter-www",
    "nrgstormcenter-content",
    "cirroenergy-content",
    "xoomenergy-content"   
  ]

  # Map of external SSL certificates used to import into ACM to create certs. These certs are stored in the nrg-shared-network AWS account in the nrg-shared-wintel project
  external_ssl_certs = {
    aem_nrgprotects_www_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_nrgprotects_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_nrgprotects_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_nrgprotects_www_ssl_cert_private_key.secret_string)
    },
    aem_nrgprotects_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_nrgprotects_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_nrgprotects_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_nrgprotects_content_ssl_cert_private_key.secret_string)
    },
    aem_gme_www_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_gme_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_gme_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_gme_www_ssl_cert_private_key.secret_string)
    },
    aem_gme_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_gme_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_gme_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_gme_content_ssl_cert_private_key.secret_string)
    },
    aem_nrgstormcenter_www_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_nrgstormcenter_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_nrgstormcenter_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_nrgstormcenter_www_ssl_cert_private_key.secret_string)
    },
    aem_nrgstormcenter_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_nrgstormcenter_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_nrgstormcenter_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_nrgstormcenter_content_ssl_cert_private_key.secret_string)
    },
    aem_microsites_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stg_aem_mb_microsites_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stg_aem_mb_microsites_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stg_aem_mb_microsites_www_ssl_cert_private_key.secret_string)
    },
    aem_csi_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_csi_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_csi_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_mb_csi_ssl_cert_private_key.secret_string)
    }
    aem_dptx_www_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_dptx_www_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_dptx_www_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_dptx_www_ssl_cert_private_key.secret_string)
    },
    aem_dptx_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_dptx_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_dptx_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_dptx_content_ssl_cert_private_key.secret_string)
    },
    aem_nrgassets_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_nrgassets_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_nrgassets_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_nrgassets_ssl_cert_private_key.secret_string)
    },
    aem_cirro_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_cirro_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_cirro_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_cirro_content_ssl_cert_private_key.secret_string)
    },
    aem_xoom_content_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_xoom_content_ssl_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_xoom_content_ssl_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_aem_mb_xoom_content_ssl_cert_private_key.secret_string)
    }    
  }

  # SSSD Config attributes for enabling Single Sign-On w/ Active Directory using LDAP
  sssd_global_config = {
    domains                   = "nrgenergy.com,retail.nrgenergy.com"
    ldap_default_authtok      = local.secret_manager_aws_ad_ldap_service_account_credentials.ldap_authtok
    ldap_default_authtok_type = "obfuscated_password"
    ldap_default_bind_dn      = "${local.secret_manager_aws_ad_ldap_service_account_credentials.username}@nrg.com"
    ldap_search_base          = "dc=nrgenergy,dc=com"
    simple_allow_groups       = "NRG-STAGE-MB-AEM-LOCAL-DEVELOPERS-SG, NRG-STAGE-MB-AEM-LOCAL-DEVELOPERS-RETAIL-SG, NRG-STAGE-MB-AEM-LOCAL-POWERUSER-SG, NRG-STAGE-MB-AEM-LOCAL-POWERUSER-RETAIL-SG, NRG-STAGE-MB-AEM-LOCAL-ADMINS-SG, NRG-STAGE-MB-AEM-LOCAL-ADMINS-RETAIL-SG"
    tls_cacertdir             = "/etc/pki/tls"
    tls_reqcert               = "demand"

    nrgenergy = {
      domain              = "nrgenergy.com"
      ldap_search_base    = "dc=nrgenergy,dc=com"
      simple_allow_groups = "NRG-STAGE-MB-AEM-LOCAL-DEVELOPERS-SG, NRG-STAGE-MB-AEM-LOCAL-POWERUSER-SG, NRG-STAGE-MB-AEM-LOCAL-ADMINS-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG"
    },
    retail = {
      domain              = "retail.nrgenergy.com"
      ldap_search_base    = "dc=retail,dc=nrgenergy,dc=com"
      simple_allow_groups = "NRG-STAGE-MB-AEM-LOCAL-DEVELOPERS-RETAIL-SG, NRG-STAGE-MB-AEM-LOCAL-POWERUSER-RETAIL-SG, NRG-STAGE-MB-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }

  # Variables for Software installation
  download_directory     = "/opt/software"
  logs_directory         = "${local.download_directory}/logs"
  aem_software_directory = "${local.download_directory}/aem/packages"

  aem_software_s3_bucket = data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.s3_sam_bucket_id
  s3_aem_software_path   = "aem/multi-brand/software"
  s3_aem_mb_path = "aem/multi-brand"

  s3_nrgprotects_ops_config_folder_stage    = "nrgprotects/stage"
  s3_gme_ops_config_folder_stage            = "gme/stage"
  s3_nrgstormcenter_ops_config_folder_stage = "nrgstormcenter/stage"
  s3_csi_ops_config_folder_stage            = "csi/stage"
  s3_microsites_ops_config_folder_stage     = "microsites/stage"
  s3_dptx_ops_config_folder_stage           = "dptx/stage"
  s3_nrgassets_ops_config_folder_stage      = "nrgassets/stage"
  s3_cirro_ops_config_folder_stage          = "cirro/stage"
  s3_xoom_ops_config_folder_stage           = "xoom/stage"


  # WWW-Dispatcher Apache config variables
  httpd_directory        = "/etc/httpd"
  httpd_logs_directory   = "${local.httpd_directory}/logs"
  httpd_docroot_base_dir = "/var/www/html/content"
  httpd_docroot_dirs     = ["${local.httpd_docroot_base_dir}/hpdtc", "${local.httpd_docroot_base_dir}/gme","${local.httpd_docroot_base_dir}/stormcenter"]
  s3_aem_stage_www_dispatcher_config_path = "aem/multi-brand/stage/www-dispatcher"
  aem_stage_www_dispatcher_config_path_source = "configs/apache/stage/www-dispatcher"

  s3_aem_stage_dispatcher_module_path     = "aem/multi-brand/stage/dispatcher-module"
  aem_dispatcher_module_name                = "dispatcher-apache2.4-4.3.7.so"

  # Get references to AEM license key to set in cloud-init
  non_prod_license_key = nonsensitive(data.aws_secretsmanager_secret_version.nrg_stage_aem_non_prod_license_secret_version.secret_string)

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
    publisher  = "ami-07e7884ae8a0c4fce"
  }

  # AEM Author Dispatcher autoscale settings
  aem_author_dispatcher = {
    hostname    = "linawmbaemwbs01"
    webops_user = "webops"
    autoscale_config = {
      ami                     = "ami-0ffd9df33e7eabd7c"
      availability_zone_count = 2
      deregistration_delay    = 150
      desired_capacity        = 1
      min_size                = 1
      max_size                = 1
      instance_type           = "m5.xlarge"
      keypair_name            = "nrg-stage-aem-mb-app"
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
      power_user = "NRG-STAGE-MB-AEM-LOCAL-POWERUSER-SG, NRG-STAGE-MB-AEM-LOCAL-POWERUSER-RETAIL-SG"
      admin_user = "NRG-STAGE-MB-AEM-LOCAL-ADMINS-SG, NRG-STAGE-MB-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }

  # AEM WWW Dispatcher autoscale settings
  aem_www_dispatcher = {
    hostname_www1_az1 = "linawmbaemwbs02"
    hostname_www2_az1 = "linawmbaemwbs03"
	  hostname_www3_az2 = "linawmbaemwbs04"
	  hostname_www4_az2 = "linawmbaemwbs05"
    webops_user       = "webops"
    autoscale_config = {
      ami                     = "ami-0ffd9df33e7eabd7c"
      availability_zone_count = 2
      deregistration_delay    = 150
      desired_capacity        = 1
      min_size                = 1
      max_size                = 1
      instance_type           = "m5.xlarge"
      keypair_name            = "nrg-stage-aem-mb-app"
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
      power_user = "NRG-STAGE-MB-AEM-LOCAL-POWERUSER-SG, NRG-STAGE-MB-AEM-LOCAL-POWERUSER-RETAIL-SG"
      admin_user = "NRG-STAGE-MB-AEM-LOCAL-ADMINS-SG, NRG-STAGE-MB-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }

  # AEM Author Publisher autoscale settings
  aem_author_publisher = {
    aem_port = 4502
    aem_user = "aem"
    base_dir = "/opt/aem/aem-author"
    hostname = "linawmbaemaps01"
    autoscale_config = {
      ami                   = "ami-061edfdaeafec5efe"
      desired_capacity      = 1
      min_size              = 1
      max_size              = 1
      instance_type         = "m5.2xlarge"
      keypair_name          = "nrg-stage-aem-mb-app"
      root_volume_size      = 252
      encrypt_ebs           = true
      detailed_monitoring   = true
      asg_health_check_type = "EC2"
    },
    aem_start_parameters = {
      cq_file_size_limit = 8192
      cq_port            = 4502
      cq_run_mode        = "author,crx3tar-nofds,nosamplecontent,stg,mb"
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
      power_user = "NRG-STAGE-MB-AEM-LOCAL-POWERUSER-SG, NRG-STAGE-MB-AEM-LOCAL-POWERUSER-RETAIL-SG"
      admin_user = "NRG-STAGE-MB-AEM-LOCAL-ADMINS-SG, NRG-STAGE-MB-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }

  # AEM WWW Publisher autoscale settings
  aem_www_publisher = {
    aem_port          = 4503
    aem_user          = "aem"
    base_dir          = "/opt/aem/aem-publisher"
    hostname_pub1_az1 = "linawmbaemaps02"
    hostname_pub2_az1 = "linawmbaemaps03"
	  hostname_pub3_az2 = "linawmbaemaps04"
    hostname_pub4_az2 = "linawmbaemaps05"
    autoscale_config = {
      ami                   = "ami-005885886a158fcec"
      desired_capacity      = 1
      min_size              = 1
      max_size              = 1
      instance_type         = "m5.2xlarge"
      keypair_name          = "nrg-stage-aem-mb-app"
      root_volume_size      = 252
      encrypt_ebs           = true
      detailed_monitoring   = true
      asg_health_check_type = "EC2"
    },
    aem_start_parameters = {
      max_heap_size      = 12288
      cq_file_size_limit = 8192
      cq_port            = 4503
      cq_run_mode        = "publish,crx3tar-nofds,nosamplecontent,stg,mb"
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
      power_user = "NRG-STAGE-MB-AEM-LOCAL-POWERUSER-SG, NRG-STAGE-MB-AEM-LOCAL-POWERUSER-RETAIL-SG"
      admin_user = "NRG-STAGE-MB-AEM-LOCAL-ADMINS-SG, NRG-STAGE-MB-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
    }
  }

  # AEM Utility Server autoscale settings
  aem_utility_server = {
    hostname = "linawmbaemuts01"
    ado_config = {
      ado_agent_fqdn          = "download.agent.dev.azure.com"
      ado_agent_version       = "4.261.0"
      ado_agent_filename_base = "vsts-agent-linux-x64"
      ado_agent_dir_prefix    = "azure-agent"
      ado_agent_count         = 2
      ado_base_dir            = "/opt"
      ado_user                = "webops"
      ado_pat_token           = data.aws_secretsmanager_secret_version.nrg_digital_it_ado_pat_token_secret_version.secret_string
      ado_agent_pool          = "DIGITAL-AEM-MB-AWS-CD-STAGE"
      ado_url                 = "dev.azure.com"
      ado_organization        = "digital-it-apps"
    },
    autoscale_config = {
      ami                   = "ami-070afb9a36121f722"
      asg_health_check_type = "EC2"
      availability_zone     = ["us-east-1c"]
      desired_capacity      = 1
      detailed_monitoring   = true
      encrypt_ebs           = true
      instance_type         = "t2.medium"
      keypair_name          = "nrg-stage-aem-mb-app"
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
      power_user = "NRG-STAGE-MB-AEM-LOCAL-POWERUSER-SG, NRG-STAGE-MB-AEM-LOCAL-POWERUSER-RETAIL-SG, NRG-DIGITAL-DEVOPS-SG, NRG-DIGITAL-DEVOPS-ADMIN-SG, NRG-DIGITAL-DEVOPS-RETAIL-SG, NRG-DIGITAL-DEVOPS-ADMIN-RETAIL-SG"
      admin_user = "NRG-STAGE-MB-AEM-LOCAL-ADMINS-SG, NRG-STAGE-MB-AEM-LOCAL-ADMINS-RETAIL-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG, AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-RETAIL-SG"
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

  # AEM Dispatcher and publisher security group ingress map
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
  

additional_waf_nrg_ip_list = [
  "199.83.128.0/21",
"198.143.32.0/19",
"149.126.72.0/21",
"103.28.248.0/22",
"45.64.64.0/22",
"185.11.124.0/22",
"192.230.64.0/18",
"107.154.0.0/16",
"45.60.0.0/16",
"45.223.0.0/16",
"131.125.128.0/17",

  // Below are Fastly IPs
  "23.235.32.0/20",
  "43.249.72.0/22",
  "103.244.50.0/24",
  "103.245.222.0/23",
  "103.245.224.0/24",
  "104.156.80.0/20",
  "140.248.64.0/18",
  "140.248.128.0/17",
  "146.75.0.0/17",
  "151.101.0.0/16", 
  "157.52.64.0/18",
  "167.82.0.0/17",
  "167.82.128.0/20",
  "167.82.160.0/20",
  "167.82.224.0/20",
  "172.111.64.0/18",
  "185.31.16.0/22",
  "199.27.72.0/21",
  "199.232.0.0/16"
]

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

  s3_getobject_actions = [
    "s3:GetObject"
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
  aem_mb_author_instances_for_backup = [
    "${local.common_name_prefix}-author-publisher-instance",
    "${local.common_name_prefix}-author-dispatcher-instance",
    "${local.common_name_prefix}-utility-server-instance",
    "${local.common_name_prefix}-www1-publisher-instance",
    "${local.common_name_prefix}-www2-publisher-instance",
    "${local.common_name_prefix}-www1-dispatcher-instance",
    "${local.common_name_prefix}-www2-dispatcher-instance"
  ]
  aem_mb_www_instances_for_backup = [
    "${local.common_name_prefix}-www3-publisher-instance",
    "${local.common_name_prefix}-www4-publisher-instance",
    "${local.common_name_prefix}-www3-dispatcher-instance",
    "${local.common_name_prefix}-www4-dispatcher-instance"
  ]
  aem_mb_author_backup_schedule = "cron(0 8 * * ? *)" //8am UTC, 2am CST
  aem_mb_www_backup_schedule = "cron(0 7 * * ? *)" //7am UTC, 1am CST
  aem_mb_s3_backup_schedule = "cron(0 7 * * ? *)" //7am UTC, 1am CST
  aem_mb_author_backup_assignments_schedule = "cron(45 7 * * ? *)" //7:45am UTC, 1:45am CST
  aem_mb_www_backup_assignments_schedule = "cron(45 6 * * ? *)" //6:45am UTC, 12:45am CST
  backup_vault_events = ["BACKUP_JOB_COMPLETED", "S3_BACKUP_OBJECT_FAILED", "RESTORE_JOB_COMPLETED", "S3_RESTORE_OBJECT_FAILED"]
  aem_backup_notifications_emails = ["spatel1@nrg.com", "NRGDigitalIT-Platform@nrg.com"]

####################
# AWS ACM - nrg-mb-aem
####################

acm_certificates = {

  stg_www_nrgprotects = {
    domain = "stg-www.nrgprotects.com"
  }

  stg_content_nrgprotects = {
    domain = "stg-content.nrgprotects.com"
  }

  stg_csi_mb_nrg = {
    domain = "stg-csi-mb.nrg.com"
  }

  stg_reliantstormcenter_san = {
    domain = "stg-www.reliantstormcenter.com"
    san = [
      "stg-brand.greenmountain.com",
      "stg-brandguide.reliant.com",
      "stg-blog.cirroenergy.com"
    ]
  }

  stg_content_discountpowertx = {
    domain = "stg-content.discountpowertx.com"
  }

  stg_www_discountpowertx = {
    domain = "stg-www.discountpowertx.com"
  }

  stg2_content_greenmountainenergy = {
    domain = "stg2-content.greenmountainenergy.com"
    san = [
      "stg2-content.greenmountain.com"
    ]
  }

  stg2_www_greenmountainenergy = {
    domain = "stg2-www.greenmountainenergy.com"
    san = [
      "stg2-www.greenmountain.com"
    ]
  }

  stg1_www_nrgstormcenter = {
    domain = "stg1-www.nrgstormcenter.com"
  }

  stg1_content_nrgstormcenter = {
    domain = "stg1-content.nrgstormcenter.com"
  }

  stg_content_cirroenergy = {
    domain = "stg-content.cirroenergy.com"
  }

  stg_assets_mb_nrg = {
    domain = "stg-assets-mb.nrg.com"
  }
  stg_content_xoomenergy = {
    domain = "stg-content.xoomenergy.com"
  }
  stg_content_mystream = {
    domain = "stg-content.mystream.com"
  }
}
}
