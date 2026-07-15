locals {
  aws_account_id = {
    homeprotection_dev = "490244157609"
  }

  aws_region = "us-east-1"

  company     = "nrg"
  brand       = "nrgp"
  project     = "oam"
  environment = "dev"
  account     = "homeprotection_dev"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Home-Protection-Digital-Tools"
    OWCostCenter          = "275540"
    OWCompanyCode         = "1315"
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
  common_name_prefix   = "${local.company}-${local.brand}-${local.project}-${local.environment}"
  resource_name_prefix = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}"
  parameter_prefix     = "${local.company}-${local.brand}-${local.environment}"

  root_domain        = "nrgdigitalawscloud.com"
  zone_prefix        = replace(local.account, "_", "-")
  ecs_container_port = 8080

  nrg_network_cidr = "10.0.0.0/8"
  f5_asia_ranges   = [
    "103.135.56.0/25",
    "103.135.57.0/25",
    "103.135.56.128/25",
    "103.135.59.0/25",
    "103.135.58.128/25",
    "103.135.58.0/25",
    "159.60.189.0/24",
    "159.60.166.0/24",
    "159.60.164.0/24",
    "159.60.170.0/24",
    "159.60.172.0/24",
    "159.60.191.0/24"
  ]
  azure_ranges     = [
    "20.10.234.146/32",
    "20.10.234.176/32",
    "52.251.6.128/32",
    "52.251.6.129/32",
    "52.185.71.136/32",
    "52.185.71.137/32"
  ]

  ado_agent_instance = {
    ami         = "ami-0f9de6e2d2f067fca"
    type        = "t3.xlarge"
    storage     = "50"
    az          = "us-east-1a"
    domain_name = "ado-agent-dev"
  }

  agent_api_domain_names = {
    "dev"    = "agent-api-dev"
    "qa1"    = "agent-api-qa1"
    "dev365" = "agent-api-dev365"
    "qa365"  = "agent-api-qa365"
  }

  payment_api_domain_names = {
    "dev"    = "payment-api-dev"
    "qa1"    = "payment-api-qa1"
    "dev365" = "payment-api-dev365"
    "qa365"  = "payment-api-qa365"
  }

  partner_api_domain_names = {
    "dev" = "partner-api-dev"
  }

  claim_api_domain_names = {
    "dev" = "claim-api-dev"
  }

  unify_api_parameters = [
    "symfony_env",
    "app_debug",
    "api_environment",
    "app_secret",
    "log_file_path",
    "currency",
    "template_path",
    "brand",
    "domain",
    "root_domain",
    "sub_brand",
    "blank_sub_brand",
    "mailer_transport",
    "mailer_host",
    "mailer_user",
    "mailer_password",
    "mailer_port",
    "mailer_encryption",
    "swiftmailer_disable_delivery",
    "contact_us_email",
    "claim_documents_email",
    "lead_generation_email",
    "redis_dsn",
    "nr_install_key",
    "nr_app_name",
    "passport_url",
    "passport_api_version",
    "passport_username",
    "passport_password",
    "passport_user_type",
    "encryption_key",
    "passport_association_check",
    "unify_technician",
    "unify_depp_customer_url",
    "registration_enabled",
    "aws_region",
    "aws_private_key_path",
    "aws_cloud_front_domain",
    "aws_key_pair_id",
    "biztalk_services_certificate_path",
    "biztalk_services_wsdl_appointments",
    "biztalk_services_wsdl_address_validation",
    "biztalk_services_wsdl_profile_management",
    "biztalk_services_wsdl_payments",
    "biztalk_services_wsdl_claim_management",
    "biztalk_services_wsdl_document_management",
    "biztalk_services_wsdl_service_agreement_management",
    "biztalk_services_wsdl_product_management",
    "biztalk_services_wsdl_credit_eligibility",
    "biztalk_services_wsdl_plan_management",
    "email_from_address",
    "email_from_title",
    "ach_document_recipient",
    "other_document_recipient",
    "auth_invoice_app_client_id",
    "auth_invoice_authorization_url",
    "auth_invoice_private_key_file_path",
    "auth_invoice_public_key_file_path",
    "jwt_secret_key",
    "contractor_form_email",
    "cloudwatch_log_group",
    "cloudwatch_log_stream",
    "aws_version",
    "cognito_user_pool_id",
    "cognito_app_client_id",
    "template_logo",
    "template_color_scheme",
    "template_service_email",
    "template_phone_number",
    "template_obligor",
    "template_obligor_address",
    "template_privacy_policy",
    "template_agreement",
    "template_disclaimer",
    "template_brand_name",
    "template_sender_email",
    "template_logo_href"
  ]

  application_stacks    = ["dev", "qa1", "hf1", "dev365", "qa365"]
  application_names     = [
    "awhr-customer-api",
    "nrgp-customer-api",
    "allied-customer-api",
    "depp-technician-api",
    "depp-billing-api",
    "dispatchme-api",
    "dispatchme-identity"
  ]
  application_instances = {
    for instance in setproduct(local.application_stacks, local.application_names): "${instance[1]}-${instance[0]}" => {
      stack      = instance[0]
      name       = instance[1]
      parameters = local.application_parameters[instance[1]]
    } if local.application_services["${instance[1]}-${instance[0]}"].provision == true
  }
  application_parameters = {
    awhr-customer-api   = local.unify_api_parameters,
    nrgp-customer-api   = local.unify_api_parameters,
    allied-customer-api = local.unify_api_parameters,
    depp-technician-api = local.unify_api_parameters,
    depp-billing-api    = local.unify_api_parameters,
    dispatchme-api      = [
      "aspnetcore_environment",
      "biztalk__managedispatchurl",
      "biztalk__manageuploadurl",
      "identityserver__authapiurl",
      "identityserver__apisecret",
      "identityserver__apiname",
      "email__authinvoiceportalurl",
      "logging__sequrl",
      "file__filetype",
      "certificate__foldername",
      "certificate__biztalkcertificatesubjectname",
      "certificate__certificatepassword",
      "instrumentationkey",
      "new_relic_license_key",
      "new_relic_app_name",
      "azurefunction__useazurefuntion",
      "azurefunction__azurefunctionhosturl",
      "azurefunction__loadsecretkeyapi",
      "azurefunction__loadrsasecretkeyapi",
      "azurefunction__getclaimheaderapi",
      "azurefunction__getclaimmasterdetailapi",
      "azurefunction__getdiagnosisstatus",
      "azurefunction__getpurchlinedetailsapi",
      "azurefunction__getupdateserviceobjectapi",
      "azurefunction__processjobauthorizationapi",
      "azurefunction__getinvoicedetailsapi",
      "azurefunction__processinvoiceapi",
      "azurefunction__processjobcompletionapi",
      "azurefunction__uploadinfoapi",
      "azurefunction__loadsecretkeyquerystring",
      "azurefunction__functionkey",
      "azurefunction__tokenendpointurl",
      "azurefunction__clientid",
      "azurefunction__clientsecret",
      "azurefunction__scope",
      "azurefunction__tokenexpiryinminutes",
      "azurefunction__keyname",
      "azurefunction__headerkey",
      "azurefunction__validateapplicationclientid"
    ],
    dispatchme-identity = [
      "aspnetcore_environment",
      "logging__sequrl",
      "biztalk__managedispatchurl",
      "certificate__foldername",
      "certificate__signingcertificatename",
      "certificate__signingcertificatepassword",
      "certificate__biztalkcertificatesubjectname",
      "certificate__biztalkcertificatepassword",
      "apiresources__dispatchmecoreapi",
      "apiresources__apidescription",
      "apiresources__apisecret",
      "apiresources__apisecretvalue",
      "apiresources__displayname",
      "apiresources__description",
      "apiresources__scopedescription",
      "apiresources__apiscopename",
      "apiresources__apiscopedisplayname",
      "apiresources__apiscopedescription",
      "instrumentationkey",
      "new_relic_license_key",
      "new_relic_app_name",
      "azurefunction__useazurefuntion",
      "azurefunction__azurefunctionhosturl",
      "azurefunction__loadsecretkeyapi",
      "azurefunction__loadrsasecretkeyapi",
      "azurefunction__loadsecretkeyquerystring",
      "azurefunction__functionkey",
      "azurefunction__tokenendpointurl",
      "azurefunction__clientid",
      "azurefunction__clientsecret",
      "azurefunction__scope",
      "azurefunction__tokenexpiryinminutes",
      "azurefunction__keyname",
      "azurefunction__headerkey",
      "azurefunction__validateapplicationclientid"
    ]
  }

  application_services = {
    # Dev environment
    awhr-customer-api-dev = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "awhr-customer-api-dev"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    nrgp-customer-api-dev = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "nrgp-customer-api-dev"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    allied-customer-api-dev = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "allied-cust-api-dev"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    depp-technician-api-dev = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "depp-tech-api-dev"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    depp-billing-api-dev = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "depp-billing-api-dev"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    dispatchme-api-dev = {
      provision   = true
      cpu         = 1024
      memory      = 2048
      replicas    = 2
      repository  = "dispatchme-api"
      tag         = "latest"
      domain_name = "dispatchme-api-dev"

      healthcheck = {
        enabled    = true
        path       = "/api/base"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    dispatchme-identity-dev = {
      provision   = true
      cpu         = 1024
      memory      = 2048
      replicas    = 2
      repository  = "dispatchme-identity"
      tag         = "latest"
      domain_name = "dispatchme-ident-dev"

      healthcheck = {
        enabled    = true
        path       = "/.well-known/openid-configuration"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    # Qa1 environment
    awhr-customer-api-qa1 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "qa1"
      domain_name = "awhr-customer-api-qa1"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    nrgp-customer-api-qa1 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "qa1"
      domain_name = "nrgp-customer-api-qa1"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    allied-customer-api-qa1 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "qa1"
      domain_name = "allied-cust-api-qa1"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    depp-technician-api-qa1 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "qa1"
      domain_name = "depp-tech-api-qa1"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    depp-billing-api-qa1 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "qa1"
      domain_name = "depp-billing-api-qa1"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    dispatchme-api-qa1 = {
      provision   = true
      cpu         = 1024
      memory      = 2048
      replicas    = 2
      repository  = "dispatchme-api"
      tag         = "qa1"
      domain_name = "dispatchme-api-qa1"

      healthcheck = {
        enabled    = true
        path       = "/api/base"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    dispatchme-identity-qa1 = {
      provision   = true
      cpu         = 1024
      memory      = 2048
      replicas    = 2
      repository  = "dispatchme-identity"
      tag         = "qa1"
      domain_name = "dispatchme-ident-qa1"

      healthcheck = {
        enabled    = true
        path       = "/.well-known/openid-configuration"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    # Hf1 environment
    awhr-customer-api-hf1 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "hf1"
      domain_name = "awhr-customer-api-hf1"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    nrgp-customer-api-hf1 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "hf1"
      domain_name = "nrgp-customer-api-hf1"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    allied-customer-api-hf1 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "hf1"
      domain_name = "allied-cust-api-hf1"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    depp-technician-api-hf1 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "hf1"
      domain_name = "depp-tech-api-hf1"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    depp-billing-api-hf1 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "hf1"
      domain_name = "depp-billing-api-hf1"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    dispatchme-api-hf1 = {
      provision   = true
      cpu         = 1024
      memory      = 2048
      replicas    = 2
      repository  = "dispatchme-api"
      tag         = "hf1"
      domain_name = "dispatchme-api-hf1"

      healthcheck = {
        enabled    = true
        path       = "/api/base"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    dispatchme-identity-hf1 = {
      provision   = true
      cpu         = 1024
      memory      = 2048
      replicas    = 2
      repository  = "dispatchme-identity"
      tag         = "hf1"
      domain_name = "dispatchme-ident-hf1"

      healthcheck = {
        enabled    = true
        path       = "/.well-known/openid-configuration"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    # dev365 environment
    awhr-customer-api-dev365 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "awhr-cust-api-dev365"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    nrgp-customer-api-dev365 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "nrgp-cust-api-dev365"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    allied-customer-api-dev365 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "alied-cust-api-dev365"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    depp-technician-api-dev365 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "depp-tech-api-dev365"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    depp-billing-api-dev365 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "depp-bill-api-dev365"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    dispatchme-api-dev365 = {
      provision   = true
      cpu         = 1024
      memory      = 2048
      replicas    = 2
      repository  = "dispatchme-api"
      tag         = "latest"
      domain_name = "dispatch-api-dev365"

      healthcheck = {
        enabled    = true
        path       = "/api/base"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    dispatchme-identity-dev365 = {
      provision   = true
      cpu         = 1024
      memory      = 2048
      replicas    = 2
      repository  = "dispatchme-identity"
      tag         = "latest"
      domain_name = "dispatch-ident-dev365"

      healthcheck = {
        enabled    = true
        path       = "/.well-known/openid-configuration"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    # qa365 environment
    awhr-customer-api-qa365 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "awhr-cust-api-qa365"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    nrgp-customer-api-qa365 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "nrgp-cust-api-qa365"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    allied-customer-api-qa365 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "alied-cust-api-qa365"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    depp-technician-api-qa365 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "depp-tech-api-qa365"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    depp-billing-api-qa365 = {
      provision   = true
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      tag         = "latest"
      domain_name = "depp-bill-api-qa365"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    dispatchme-api-qa365 = {
      provision   = true
      cpu         = 1024
      memory      = 2048
      replicas    = 2
      repository  = "dispatchme-api"
      tag         = "latest"
      domain_name = "dispatch-api-qa365"

      healthcheck = {
        enabled    = true
        path       = "/api/base"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    dispatchme-identity-qa365 = {
      provision   = true
      cpu         = 1024
      memory      = 2048
      replicas    = 2
      repository  = "dispatchme-identity"
      tag         = "latest"
      domain_name = "dispatch-ident-qa365"

      healthcheck = {
        enabled    = true
        path       = "/.well-known/openid-configuration"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    }
  }

  ecr_repositories = [
    "passport",
    "awhr-web",
    "allied-web",
    "echo-cms",
    "unify-api",
    "dispatchme-api",
    "dispatchme-identity"
  ]

  api_cache_instance = {
    engine             = "redis"
    version            = "6.x"
    node_count         = 1
    node_type          = "cache.t2.medium"
    port               = 6379
    parameter_group    = "default.redis6.x"
    maintenance_window = "Sun:02:00-Sun:04:00"
  }

  payment_consent_logs = [
    "awhr-customer-api",
    "depp-customer-api",
    "nrgp-customer-api",
    "allied-customer-api",
    "depp-technician-api",
    "depp-billing-api"
  ]
  payment_consent_log_instances = toset([
    for instance in setproduct(local.application_stacks, local.payment_consent_logs): "${instance[1]}-${instance[0]}"
  ])

  frontend_names = [
    "allied-web",
    "awhr-web",
    "awhr-customer-portal",
    "nrgp-customer-portal",
    "allied-customer-portal",
    "depp-technician-portal",
    "depp-billing-portal",
    "invoice-portal"
  ]
  frontend_instances = {
    for instance in setproduct(local.application_stacks, local.frontend_names): "${instance[1]}-${instance[0]}" => {
      stack      = instance[0]
      name       = instance[1]
      parameters = local.frontend_parameters["${instance[1]}-${instance[0]}"]
    } if local.frontend_parameters["${instance[1]}-${instance[0]}"].provision == true
  }
  frontend_parameters = {
    # Dev environment
    allied-web-dev = {
      provision     = true
      domain_name   = "allied-web-dev"
      s3_subfolder  = "allied-web-dev"
      document_root = "index.html"
    },
    awhr-web-dev = {
      provision     = true
      domain_name   = "awhr-web-dev"
      s3_subfolder  = "awhr-web-dev"
      document_root = "index.html"
    },
    awhr-customer-portal-dev = {
      provision     = true
      domain_name   = "awhr-customer-dev"
      s3_subfolder  = "awhr-customer-portal-dev"
      document_root = "index.html"
    },
    nrgp-customer-portal-dev = {
      provision     = true
      domain_name   = "nrgp-customer-dev"
      s3_subfolder  = "nrgp-customer-portal-dev"
      document_root = "index.html"
    },
    allied-customer-portal-dev = {
      provision     = true
      domain_name   = "allied-cust-dev"
      s3_subfolder  = "allied-customer-portal-dev"
      document_root = "index.html"
    },
    depp-technician-portal-dev = {
      provision     = true
      domain_name   = "depp-technician-dev"
      s3_subfolder  = "depp-technician-portal-dev"
      document_root = "index.html"
    },
    depp-billing-portal-dev = {
      provision     = true
      domain_name   = "depp-billing-dev"
      s3_subfolder  = "depp-billing-portal-dev"
      document_root = "index.html"
    },
    invoice-portal-dev = {
      provision     = true
      domain_name   = "invoice-dev"
      s3_subfolder  = "invoice-portal-dev"
      document_root = "index.html"
    },
    # Qa1 environment
    allied-web-qa1 = {
      provision     = false
      domain_name   = "allied-web-qa1"
      s3_subfolder  = "allied-web-qa1"
      document_root = "index.html"
    },
    awhr-web-qa1 = {
      provision     = false
      domain_name   = "awhr-web-qa1"
      s3_subfolder  = "awhr-web-qa1"
      document_root = "index.html"
    },
    awhr-customer-portal-qa1 = {
      provision     = true
      domain_name   = "awhr-customer-qa1"
      s3_subfolder  = "awhr-customer-portal-qa1"
      document_root = "index.html"
    },
    nrgp-customer-portal-qa1 = {
      provision     = true
      domain_name   = "nrgp-customer-qa1"
      s3_subfolder  = "nrgp-customer-portal-qa1"
      document_root = "index.html"
    },
    allied-customer-portal-qa1 = {
      provision     = true
      domain_name   = "allied-cust-qa1"
      s3_subfolder  = "allied-customer-portal-qa1"
      document_root = "index.html"
    },
    depp-technician-portal-qa1 = {
      provision     = true
      domain_name   = "depp-technician-qa1"
      s3_subfolder  = "depp-technician-portal-qa1"
      document_root = "index.html"
    },
    depp-billing-portal-qa1 = {
      provision     = true
      domain_name   = "depp-billing-qa1"
      s3_subfolder  = "depp-billing-portal-qa1"
      document_root = "index.html"
    },
    invoice-portal-qa1 = {
      provision     = true
      domain_name   = "invoice-qa1"
      s3_subfolder  = "invoice-portal-qa1"
      document_root = "index.html"
    },
    # Hf1 environment
    allied-web-hf1 = {
      provision     = false
      domain_name   = "allied-web-hf1"
      s3_subfolder  = "allied-web-hf1"
      document_root = "index.html"
    },
    awhr-web-hf1 = {
      provision     = false
      domain_name   = "awhr-web-hf1"
      s3_subfolder  = "awhr-web-hf1"
      document_root = "index.html"
    },
    awhr-customer-portal-hf1 = {
      provision     = true
      domain_name   = "awhr-customer-hf1"
      s3_subfolder  = "awhr-customer-portal-hf1"
      document_root = "index.html"
    },
    nrgp-customer-portal-hf1 = {
      provision     = true
      domain_name   = "nrgp-customer-hf1"
      s3_subfolder  = "nrgp-customer-portal-hf1"
      document_root = "index.html"
    },
    allied-customer-portal-hf1 = {
      provision     = true
      domain_name   = "allied-cust-hf1"
      s3_subfolder  = "allied-customer-portal-hf1"
      document_root = "index.html"
    },
    depp-technician-portal-hf1 = {
      provision     = true
      domain_name   = "depp-technician-hf1"
      s3_subfolder  = "depp-technician-portal-hf1"
      document_root = "index.html"
    },
    depp-billing-portal-hf1 = {
      provision     = true
      domain_name   = "depp-billing-hf1"
      s3_subfolder  = "depp-billing-portal-hf1"
      document_root = "index.html"
    },
    invoice-portal-hf1 = {
      provision     = true
      domain_name   = "invoice-hf1"
      s3_subfolder  = "invoice-portal-hf1"
      document_root = "index.html"
    },
    # dev365 environment
    allied-web-dev365 = {
      provision     = false
      domain_name   = "allied-web-dev365"
      s3_subfolder  = "allied-web-dev365"
      document_root = "index.html"
    },
    awhr-web-dev365 = {
      provision     = false
      domain_name   = "awhr-web-dev365"
      s3_subfolder  = "awhr-web-dev365"
      document_root = "index.html"
    },
    awhr-customer-portal-dev365 = {
      provision     = true
      domain_name   = "awhr-customer-dev365"
      s3_subfolder  = "awhr-customer-portal-dev365"
      document_root = "index.html"
    },
    nrgp-customer-portal-dev365 = {
      provision     = true
      domain_name   = "nrgp-customer-dev365"
      s3_subfolder  = "nrgp-customer-portal-dev365"
      document_root = "index.html"
    },
    allied-customer-portal-dev365 = {
      provision     = true
      domain_name   = "allied-cust-dev365"
      s3_subfolder  = "allied-customer-portal-dev365"
      document_root = "index.html"
    },
    depp-technician-portal-dev365 = {
      provision     = true
      domain_name   = "depp-tech-dev365"
      s3_subfolder  = "depp-technician-portal-dev365"
      document_root = "index.html"
    },
    depp-billing-portal-dev365 = {
      provision     = true
      domain_name   = "depp-billing-dev365"
      s3_subfolder  = "depp-billing-portal-dev365"
      document_root = "index.html"
    },
    invoice-portal-dev365 = {
      provision     = true
      domain_name   = "invoice-dev365"
      s3_subfolder  = "invoice-portal-dev365"
      document_root = "index.html"
    },
    # qa365 environment
    allied-web-qa365 = {
      provision     = false
      domain_name   = "allied-web-qa365"
      s3_subfolder  = "allied-web-qa365"
      document_root = "index.html"
    },
    awhr-web-qa365 = {
      provision     = false
      domain_name   = "awhr-web-qa365"
      s3_subfolder  = "awhr-web-qa365"
      document_root = "index.html"
    },
    awhr-customer-portal-qa365 = {
      provision     = true
      domain_name   = "awhr-customer-qa365"
      s3_subfolder  = "awhr-customer-portal-qa365"
      document_root = "index.html"
    },
    nrgp-customer-portal-qa365 = {
      provision     = true
      domain_name   = "nrgp-customer-qa365"
      s3_subfolder  = "nrgp-customer-portal-qa365"
      document_root = "index.html"
    },
    allied-customer-portal-qa365 = {
      provision     = true
      domain_name   = "allied-cust-qa365"
      s3_subfolder  = "allied-customer-portal-qa365"
      document_root = "index.html"
    },
    depp-technician-portal-qa365 = {
      provision     = true
      domain_name   = "depp-tech-qa365"
      s3_subfolder  = "depp-technician-portal-qa365"
      document_root = "index.html"
    },
    depp-billing-portal-qa365 = {
      provision     = true
      domain_name   = "depp-billing-qa365"
      s3_subfolder  = "depp-billing-portal-qa365"
      document_root = "index.html"
    },
    invoice-portal-qa365 = {
      provision     = true
      domain_name   = "invoice-qa365"
      s3_subfolder  = "invoice-portal-qa365"
      document_root = "index.html"
    }
  }

  agent_api_stacks = ["dev", "qa1", "dev365", "qa365"]
  portal_api_stacks = ["dev", "qa1", "dev365", "qa365"]
  payment_api_stacks = ["dev", "qa1", "dev365", "qa365"]
  partner_api_stacks = ["dev"]
  claim_api_stacks = ["dev"]
  user_api_stacks = ["dev", "qa1", "hf1", "dev365", "qa365"]

  tempauth_pool_stacks = ["dev"]

  ecs_task_execution_role_ssm_actions = [
    "ssm:GetParameters"
  ]

  ecs_task_role_ses_actions = [
    "ses:SendEmail",
  ]

  ecs_task_role_cognito_actions = [
    "cognito-idp:AdminInitiateAuth",
    "cognito-idp:AdminGetUser",
    "cognito-idp:AdminCreateUser",
    "cognito-idp:AdminRespondToAuthChallenge",
    "cognito-idp:AdminUpdateUserAttributes",
    "cognito-idp:AdminEnableUser",
    "cognito-idp:AdminDisableUser",
    "cognito-idp:AdminResetUserPassword",
    "cognito-idp:ListUsers"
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
    "s3:ReplicateDelete",
    "s3:ReplicateObject",
    "s3:RestoreObject"
  ]

  cognito_logging_role_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:DescribeLogStreams",
    "logs:PutLogEvents"
  ]

  kms_admin_actions = [
    "kms:*"
  ]

  kms_consumer_actions = [
    "kms:Describe*",
    "kms:GenerateDataKey",
    "kms:Decrypt"
  ]

  kms_producer_actions = [
    "kms:CreateGrant"
  ]

  oam_user_pool_password_policy = {
    dev = {
      minimum_length                   = 8
      require_lowercase                = false,
      require_numbers                  = false,
      require_symbols                  = false,
      require_uppercase                = false,
      temporary_password_validity_days = 7
    },
    qa1 = {
      minimum_length                   = 8
      require_lowercase                = false,
      require_numbers                  = false,
      require_symbols                  = false,
      require_uppercase                = false,
      temporary_password_validity_days = 7
    },
    hf1 = {
      minimum_length                   = 8
      require_lowercase                = false,
      require_numbers                  = false,
      require_symbols                  = false,
      require_uppercase                = false,
      temporary_password_validity_days = 7
    },
    dev365 = {
      minimum_length                   = 8
      require_lowercase                = false,
      require_numbers                  = false,
      require_symbols                  = false,
      require_uppercase                = false,
      temporary_password_validity_days = 7
    }
    qa365 = {
      minimum_length                   = 8
      require_lowercase                = false,
      require_numbers                  = false,
      require_symbols                  = false,
      require_uppercase                = false,
      temporary_password_validity_days = 7
    }
  }

  oam_claim_pool_password_policy = {
    dev = {
      minimum_length                   = 8
      require_lowercase                = false,
      require_numbers                  = false,
      require_symbols                  = false,
      require_uppercase                = false,
      temporary_password_validity_days = 7
    }
  }

  oam_tempauth_pool_password_policy = {
    dev = {
      minimum_length                   = 8
      require_lowercase                = false,
      require_numbers                  = false,
      require_symbols                  = false,
      require_uppercase                = false,
      temporary_password_validity_days = 7
    }
  }

  oam_user_pool_auth_flows = {
    dev = [
      "ALLOW_CUSTOM_AUTH",
      "ALLOW_USER_PASSWORD_AUTH",
      "ALLOW_USER_SRP_AUTH",
      "ALLOW_REFRESH_TOKEN_AUTH",
      "ALLOW_ADMIN_USER_PASSWORD_AUTH"
    ],
    qa1 = [
      "ALLOW_CUSTOM_AUTH",
      "ALLOW_USER_PASSWORD_AUTH",
      "ALLOW_USER_SRP_AUTH",
      "ALLOW_REFRESH_TOKEN_AUTH",
      "ALLOW_ADMIN_USER_PASSWORD_AUTH"
    ],
    hf1 = [
      "ALLOW_CUSTOM_AUTH",
      "ALLOW_USER_PASSWORD_AUTH",
      "ALLOW_USER_SRP_AUTH",
      "ALLOW_REFRESH_TOKEN_AUTH",
      "ALLOW_ADMIN_USER_PASSWORD_AUTH"
    ],
    dev365 = [
      "ALLOW_CUSTOM_AUTH",
      "ALLOW_USER_PASSWORD_AUTH",
      "ALLOW_USER_SRP_AUTH",
      "ALLOW_REFRESH_TOKEN_AUTH",
      "ALLOW_ADMIN_USER_PASSWORD_AUTH"
    ]
    qa365 = [
      "ALLOW_CUSTOM_AUTH",
      "ALLOW_USER_PASSWORD_AUTH",
      "ALLOW_USER_SRP_AUTH",
      "ALLOW_REFRESH_TOKEN_AUTH",
      "ALLOW_ADMIN_USER_PASSWORD_AUTH"
    ]
  }

  oam_claim_pool_auth_flows = {
    dev = [
      "ALLOW_CUSTOM_AUTH",
      "ALLOW_USER_PASSWORD_AUTH",
      "ALLOW_USER_SRP_AUTH",
      "ALLOW_REFRESH_TOKEN_AUTH",
      "ALLOW_ADMIN_USER_PASSWORD_AUTH"
    ]
  }

  oam_tempauth_pool_auth_flows = {
    dev = [
      "ALLOW_CUSTOM_AUTH",
      "ALLOW_USER_PASSWORD_AUTH",
      "ALLOW_USER_SRP_AUTH",
      "ALLOW_REFRESH_TOKEN_AUTH",
      "ALLOW_ADMIN_USER_PASSWORD_AUTH"
    ]
  }

  oam_customer_care_identity = {
    dev    = "Services_IT_Digital_Tools@nrg.com"
    qa1    = "Services_IT_Digital_Tools@nrg.com"
    hf1    = "Services_IT_Digital_Tools@nrg.com"
    dev365 = "Services_IT_Digital_Tools@nrg.com"
    qa365  = "Services_IT_Digital_Tools@nrg.com"
  }

  oam_test_users_identity = {
    dev    = "hptest.nrgenergy.com"
    qa1    = "hptest.nrgenergy.com"
    hf1    = "hptest.nrgenergy.com"
    dev365 = "hptest.nrgenergy.com"
    qa365  = "hptest.nrgenergy.com"
  }

  oam_claim_api_customer_passwords = {
    dev = var.claim_api_default_password_dev
  }
}
