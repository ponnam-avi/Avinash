locals {
  aws_account_id = {
    homeprotection_prod = "484809419074"
  }

  aws_region = "us-east-1"

  company     = "nrg"
  brand       = "nrgp"
  project     = "oam"
  environment = "prod"
  account     = "homeprotection_prod"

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

  nrg_network_cidr   = "10.0.0.0/8"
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
    "159.60.191.0/24",
    "159.60.184.0/24",
    "159.60.186.0/24"
  ]
  azure_ranges     = [
    "20.10.234.146/32",
    "20.10.234.176/32",
    "52.251.6.128/32",
    "52.251.6.129/32",
    "52.185.71.136/32",
    "52.185.71.137/32"
  ]

  root_domain        = "nrgdigitalawscloud.com"
  zone_prefix        = replace(local.account, "_", "-")

  agent_api_domain_name = "agent-api"
  claim_api_domain_name = "claim-api"
  portal_api_domain_name = "portal-api"
  payment_api_domain_name = "payment-api"
  partner_api_domain_name = "partner-api"

  ecs_alb_waf_log_retention = 90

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

  application_names = [
    "allied-web",
    "awhr-customer-api",
    "nrgp-customer-api",
    "allied-customer-api",
    "depp-technician-api",
    "depp-billing-api",
    "dispatchme-api",
    "dispatchme-identity"
  ]

  application_parameters = {
    allied-web = [
      "base_url",
      "server_name",
      "smtp_from",
      "smtp_host",
      "smtp_user",
      "smtp_password",
      "smtp_secure",
      "smtp_port",
      "sf_work_orders_url",
      "sf_work_verification_url",
      "sf_cashout_url",
      "oam_login_url",
      "oam_registration_url",
      "oam_google_tag_key",
      "adobe_tracking_url",
      "configcat_key",
      "dynatrace_tracking_url"
    ],
    awhr-customer-api   = local.unify_api_parameters,
    nrgp-customer-api   = local.unify_api_parameters,
    allied-customer-api   = local.unify_api_parameters,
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
    allied-web = {
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "allied-web"
      port        = 8080
      domain_name = "allied-web"

      healthcheck = {
        enabled    = true
        path       = "/"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    awhr-customer-api = {
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      port        = 8080
      domain_name = "awhr-customer-api"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    nrgp-customer-api = {
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      port        = 8080
      domain_name = "nrgp-customer-api"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    allied-customer-api = {
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      port        = 8080
      domain_name = "allied-cust-api"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    depp-technician-api = {
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      port        = 8080
      domain_name = "depp-tech-api"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    depp-billing-api = {
      cpu         = 256
      memory      = 512
      replicas    = 2
      repository  = "unify-api"
      port        = 8080
      domain_name = "depp-billing-api"

      healthcheck = {
        enabled    = true
        path       = "/services/legal-terms/terms-of-use"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    dispatchme-api = {
      cpu         = 1024
      memory      = 2048
      replicas    = 2
      repository  = "dispatchme-api"
      port        = 8080
      domain_name = "dispatchme-api"

      healthcheck = {
        enabled    = true
        path       = "/api/base"
        timeout    = 10
        interval   = 60
        http_codes = "200"
      }
    },
    dispatchme-identity = {
      cpu         = 1024
      memory      = 2048
      replicas    = 2
      repository  = "dispatchme-identity"
      port        = 8080
      domain_name = "dispatchme-ident"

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
    "depp-web",
    "echo-cms",
    "unify-api",
    "dispatchme-api",
    "dispatchme-identity"
  ]

  passport_rds_instance = {
    engine_version     = "5.7.44"
    instance_type      = "db.t3.medium"
    storage_type       = "io1"
    storage_size       = 100
    max_storage_size   = 200
    storage_iops       = 1000
    backup_retention   = 14
    backup_window      = "08:00-09:59"
    maintenance_window = "Sun:10:00-Sun:11:59"
    multi_az           = true
    ca_cert_identifier = "rds-ca-rsa2048-g1"
  }

  echo_cms_rds_instance = {
    engine_version     = "5.7.44"
    instance_type      = "db.t3.medium"
    storage_type       = "io1"
    storage_size       = 100
    max_storage_size   = 200
    storage_iops       = 1000
    backup_retention   = 14
    backup_window      = "08:00-09:59"
    maintenance_window = "Sun:10:00-Sun:11:59"
    multi_az           = true
    ca_cert_identifier = "rds-ca-rsa2048-g1"
  }

  api_cache_instance = {
    engine             = "redis"
    version            = "6.x"
    node_count         = 2
    node_type          = "cache.t2.medium"
    port               = 6379
    parameter_group    = "default.redis6.x"
    maintenance_window = "Sun:02:00-Sun:04:00"
    multi_az           = true
  }

  payment_consent_logs = [
    "awhr-customer-api",
    "depp-customer-api",
    "nrgp-customer-api",
    "allied-customer-api",
    "depp-technician-api",
    "depp-billing-api"
  ]

  frontend_names = [
    "allied-webng",
    "awhr-webng",
    "awhr-customer-portal",
    "nrgp-customer-portal",
    "allied-customer-portal",
    "depp-technician-portal",
    "depp-billing-portal",
    "invoice-portal"
  ]

  frontend_parameters = {
    allied-webng = {
      domain_name   = "allied-webng"
      s3_subfolder  = "allied-webng-prod"
      document_root = "index.html"
    },
    awhr-webng = {
      domain_name   = "awhr-webng"
      s3_subfolder  = "awhr-webng-prod"
      document_root = "index.html"
    },
    awhr-customer-portal = {
      domain_name   = "awhr-customer"
      # s3_subfolder  = "awhr-customer-portal-prod/assets/maintenance-page/awhr"
      # document_root = "maintenance-page.html"
      s3_subfolder  = "awhr-customer-portal-prod"
      document_root = "index.html"
    },
    nrgp-customer-portal = {
      domain_name   = "nrgp-customer"
      # s3_subfolder  = "nrgp-customer-portal-prod/assets/maintenance-page"
      # document_root = "maintenance-page.html"
      s3_subfolder  = "nrgp-customer-portal-prod"
      document_root = "index.html"
    },
    allied-customer-portal = {
      domain_name   = "allied-cust"
      s3_subfolder  = "allied-customer-portal-prod"
      # document_root = "maintenance-page.html"
      document_root = "index.html"
    },
    depp-technician-portal = {
      domain_name   = "depp-technician"
      # s3_subfolder  = "depp-technician-portal-prod/assets/maintenance-page"
      # document_root = "maintenance-page.html"
      s3_subfolder  = "depp-technician-portal-prod"
      document_root = "index.html"
    },
    depp-billing-portal = {
      domain_name   = "depp-billing"
      # s3_subfolder  = "depp-billing-portal-prod/assets/maintenance-page/depp"
      # document_root = "maintenance-page.html"
      s3_subfolder  = "depp-billing-portal-prod"
      document_root = "index.html"
    },
    invoice-portal = {
      domain_name   = "invoice"
      s3_subfolder  = "invoice-portal-prod"
      document_root = "index.html"
    }
  }

  ecs_task_execution_role_ssm_actions = [
    "ssm:GetParameters"
  ]

  ecs_task_role_ses_actions = [
    "ses:SendEmail"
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

  oam_claim_pool_password_policy = {
    minimum_length                   = 8
    require_lowercase                = false
    require_numbers                  = false
    require_symbols                  = false
    require_uppercase                = false
    temporary_password_validity_days = 7
  }

  oam_user_pool_password_policy = {
    minimum_length                   = 8
    require_lowercase                = false
    require_numbers                  = false
    require_symbols                  = false
    require_uppercase                = false
    temporary_password_validity_days = 7
  }

  oam_claim_pool_auth_flows = [
    "ALLOW_CUSTOM_AUTH",
    "ALLOW_USER_PASSWORD_AUTH",
    "ALLOW_USER_SRP_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH",
    "ALLOW_ADMIN_USER_PASSWORD_AUTH"
  ]

  oam_user_pool_auth_flows = [
    "ALLOW_CUSTOM_AUTH",
    "ALLOW_USER_PASSWORD_AUTH",
    "ALLOW_USER_SRP_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH",
    "ALLOW_ADMIN_USER_PASSWORD_AUTH"
  ]

  oam_user_pool_ses_identity = "account.nrgprotects.com"
  oam_user_pool_from_email   = "no-reply@account.nrgprotects.com"
}
