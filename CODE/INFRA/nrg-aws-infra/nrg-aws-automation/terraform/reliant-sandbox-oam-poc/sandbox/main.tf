####################
# Get Terraform state from reliant-sandbox-infrastructure workspace
####################
data "terraform_remote_state" "infrastructure_reliant_sandbox" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-reliant-sandbox"
      #name = "reliant-sandbox-infrastructure"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-sandbox"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network Workspaceapp_secrets_manager_access_policy_doc

####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace_core" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}


####################
# Invoke Module to create NRG Lambda@Edge Execution Role used to execute lambda functions at Edge locations 
####################
module "lambda_at_edge_execution_role_sandbox" {
  source = "../../nrg-digital-commons/modules/cross-account-role/"

  role_name        = "svc-${local.company}-${local.brand}-${local.environment}-lambda-at-edge-execution-role"
  role_description = "NRG Lambda@Edge Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_Digital_API_Lambda_Access = data.aws_iam_policy_document.cookie_filter_lambda_execution_access.json
  }
}

data "aws_iam_policy_document" "cookie_filter_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:function:*"
    ]
  }

}

module "reliant_oam_sandbox_application" {
  source = "app.terraform.io/nrg-digital/digital-oe-oam-app/aws"
  
  # Environment & Tags
  app_display_name                                     = local.app_display_name
  company_name                                         = local.company
  brand_name                                           = local.brand
  zone_prefix                                          = local.zone_prefix
  aws_account_id                                       = local.aws_account_id.reliant_sandbox
  environment                                          = local.environment
  ccoe_naming_standards                                = local.ccoe_naming_standards
  common_tags                                          = local.common_tags
  common_name_prefix                                   = local.common_name_prefix
  aws_region                                           = local.aws_region
  cross_acct_role_policy_type                          = local.policy_type
  create_sam_artifacts_bucket                          = false
  private_zone_id                                      = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.reliant_sandbox_private_zone_id
  resources_for_secrets_manager_access_policy          = ["arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:secret:secrets/kv/app/*"]
  app_lambda_execution_role_inline_policies_additional = { "${title(local.brand)}_LambdaExecAdditional_Access" = data.aws_iam_policy_document.reliant_sandbox_lambda_execution_role_additional_access.json }


  # CIAM API Gateways
  create_api_gateways = local.public_api_gateways

  create_static_assets_cloudfronts = [
    {
      cloudfront_app_name                         = "test-app1"
      site_domain_name                            = local.test_app1_site_domain_name
      s3_ops_config_folder                        = local.s3_sandbox_app1_ops_config_folder
      s3_static_assets_bucket_name                = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-test-app1-sa"
      website_config_index_suffix                 = "index.html"
      cf_s3_origin_default_cache_policy_id        = aws_cloudfront_cache_policy.reliant-sandbox-cf-s3-origin-cache-policy.id
      cf_s3_origin_robots_cache_policy_id         = aws_cloudfront_cache_policy.reliant-sandbox-cf-s3-origin-cache-policy.id
      cf_s3_origin_favicon_cache_policy_id        = aws_cloudfront_cache_policy.reliant-sandbox-cf-s3-origin-cache-policy.id
      lae_maintenance_and_redirects_function_name = "${local.common_name_prefix}-test-app1-lae-maintenance-and-redirects-fn"
      is_external_domain                   = false
      cf_custom_error_response = [{
        error_caching_min_ttl = "10"
        error_code            = "404"
        response_code         = "404"
        response_page_path    = "/index.html"
      }]
      alb_with_contextpath = {
      "partner-demand-response-alb" = {
        alb_name           = "partner-demand-response"
        subnet_ids         = values(data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.core_app_subnets)
        security_group_ids = [data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.vpc_default_security_group_id]
        context_path       = []
        target_group_config = {
          "nrg-dp-demand-response-tg" = {
            target_group_name = "nrg-dp-demand-response-tg"
            target_group_port = 80
            vpc_id            = data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.vpc_id
            health_check = {
              enabled             = true
              path                = "/health"
              healthy_threshold   = 2
              unhealthy_threshold = 2
              interval            = 30
              timeout             = 5
              matcher             = "200"
            }
            listener_rules = {
              priority      = 1
              path_pattern  = "/dld/programs/partner-demand-response*"
              query_string  = {
                key   = "partner"
                value = "RH"
              }
            }
          }
        }
        lambda_function_association = {}
      }
    }
      additional_origins_map = {}
      additional_ordered_cache_behaviors = [
        {
          path_pattern             = "/dld/programs/partner-demand-response*"
          target_origin_id         = "partner-demand-response-alb"
          viewer_protocol_policy   = "redirect-to-https"
          allowed_methods          = ["GET", "HEAD", "OPTIONS", "PUT", "POST", "PATCH", "DELETE"]
          cached_methods           = ["GET", "HEAD"]
          compress                 = true
          use_forwarded_values     = false
          cache_policy_id          = data.aws_cloudfront_cache_policy.caching_disabled.id
          origin_request_policy_id = data.aws_cloudfront_origin_request_policy.all_viewer_except_host_header.id
        }
      ]
  },
    {
      cloudfront_app_name                         = "test-app2"
      site_domain_name                            = local.test_app2_site_domain_name
      s3_ops_config_folder                        = local.s3_sandbox_app2_ops_config_folder
      s3_static_assets_bucket_name                = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-test-app2-sa"
      website_config_index_suffix                 = "index.html"
      cf_s3_origin_default_cache_policy_id        = aws_cloudfront_cache_policy.reliant-sandbox-cf-s3-origin-cache-policy.id
      cf_s3_origin_robots_cache_policy_id         = aws_cloudfront_cache_policy.reliant-sandbox-cf-s3-origin-cache-policy.id
      cf_s3_origin_favicon_cache_policy_id        = aws_cloudfront_cache_policy.reliant-sandbox-cf-s3-origin-cache-policy.id
      lae_maintenance_and_redirects_function_name = "${local.common_name_prefix}-test-app2-lae-maintenance-and-redirects-fn"
      is_external_domain                   = false
      cf_custom_error_response = [{
        error_caching_min_ttl = "10"
        error_code            = "404"
        response_code         = "404"
        response_page_path    = "/index.html"
      }]
      additional_origins_map = {}
      additional_ordered_cache_behaviors = []
    },
    {
      cloudfront_app_name                         = "test-app3"
      site_domain_name                            = local.test_app3_site_domain_name
      s3_ops_config_folder                        = local.s3_sandbox_app3_ops_config_folder
      s3_static_assets_bucket_name                = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-test-app3-sa"
      website_config_index_suffix                 = "index.html"
      cf_s3_origin_default_cache_policy_id        = aws_cloudfront_cache_policy.reliant-sandbox-cf-s3-origin-cache-policy.id
      cf_s3_origin_robots_cache_policy_id         = aws_cloudfront_cache_policy.reliant-sandbox-cf-s3-origin-cache-policy.id
      cf_s3_origin_favicon_cache_policy_id        = aws_cloudfront_cache_policy.reliant-sandbox-cf-s3-origin-cache-policy.id
      lae_maintenance_and_redirects_function_name = "${local.common_name_prefix}-test-app3-lae-maintenance-and-redirects-fn"
      is_external_domain                   = false
      cf_custom_error_response = [{
        error_caching_min_ttl = "10"
        error_code            = "404"
        response_code         = "404"
        response_page_path    = "/index.html"
      }]
      alb_with_contextpath = {
      "partner-demand-response-alb-app3" = {
        alb_name           = "pdr-test-app3"
        subnet_ids         = values(data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.core_app_subnets)
        security_group_ids = [data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.vpc_default_security_group_id]
        context_path       = []
        target_group_config = {
          "nrg-dp-demand-response-tg-app3" = {
            target_group_name = "nrg-pdr-tg-app3"
            target_group_port = 80
            vpc_id            = data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.vpc_id
            health_check = {
              enabled             = true
              path                = "/health"
              healthy_threshold   = 2
              unhealthy_threshold = 2
              interval            = 30
              timeout             = 5
              matcher             = "200"
            }
            listener_rules = {
              priority      = 1
              path_pattern  = "/dld/programs/partner-demand-response*"
              query_string  = {
                key   = "partner"
                value = "RH"
              }
            }
          }
        }
        lambda_function_association = {}
      }
    }
      additional_origins_map = {
        api_gateway = {
          domain_name = "8lsivf4xy2.execute-api.us-east-1.amazonaws.com"
          custom_origin_config = {
            http_port              = 80
            https_port             = 443
            origin_protocol_policy = "https-only"
            origin_ssl_protocols   = ["TLSv1.2"]
          }
          origin_custom_headers = [{
            name  = "x-cf-secret"
            value = "demossr"
          }]
        }
      }
      additional_ordered_cache_behaviors = [
        {
          path_pattern           = "/static/cc/*"
          target_origin_id       = "app_bucket"
          viewer_protocol_policy = "redirect-to-https"
          allowed_methods        = ["GET", "HEAD"]
          cached_methods         = ["GET", "HEAD"]
          compress               = true
          use_forwarded_values   = false
          cache_policy_id        = aws_cloudfront_cache_policy.reliant-sandbox-cf-s3-origin-cache-policy.id
          origin_request_policy_id = null
        },
        {
          path_pattern             = "/ssr/cc"
          target_origin_id         = "api_gateway"
          viewer_protocol_policy   = "redirect-to-https"
          allowed_methods          = ["GET", "HEAD", "OPTIONS", "PUT", "POST", "PATCH", "DELETE"]
          cached_methods           = ["GET", "HEAD"]
          compress                 = true
          use_forwarded_values     = false
          cache_policy_id          = data.aws_cloudfront_cache_policy.caching_disabled.id
          origin_request_policy_id = data.aws_cloudfront_origin_request_policy.all_viewer_except_host_header.id
        },
        {
          path_pattern                = "/ssr/cc/*"
          target_origin_id            = "api_gateway"
          viewer_protocol_policy      = "redirect-to-https"
          allowed_methods             = ["GET", "HEAD", "OPTIONS", "PUT", "POST", "PATCH", "DELETE"]
          cached_methods              = ["GET", "HEAD"]
          compress                    = true
          use_forwarded_values        = false
          cache_policy_id             = data.aws_cloudfront_cache_policy.caching_disabled.id
          origin_request_policy_id    = data.aws_cloudfront_origin_request_policy.all_viewer_except_host_header.id
        },
        {
          path_pattern             = "/dld/programs/partner-demand-response*"
          target_origin_id         = "pdr-test-app3-alb"
          viewer_protocol_policy   = "redirect-to-https"
          allowed_methods          = ["GET", "HEAD", "OPTIONS", "PUT", "POST", "PATCH", "DELETE"]
          cached_methods           = ["GET", "HEAD"]
          compress                 = true
          use_forwarded_values     = false
          cache_policy_id          = data.aws_cloudfront_cache_policy.caching_disabled.id
          origin_request_policy_id = data.aws_cloudfront_origin_request_policy.all_viewer_except_host_header.id
        }
      ]
    },
    {
      cloudfront_app_name                         = "test-app4"
      site_domain_name                            = local.test_app4_site_domain_name
      s3_ops_config_folder                        = local.s3_sandbox_app3_ops_config_folder
      s3_static_assets_bucket_name                = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-test-app4-sa"
      website_config_index_suffix                 = "index.html"
      cf_s3_origin_default_cache_policy_id        = aws_cloudfront_cache_policy.reliant-sandbox-cf-s3-origin-cache-policy.id
      cf_s3_origin_robots_cache_policy_id         = aws_cloudfront_cache_policy.reliant-sandbox-cf-s3-origin-cache-policy.id
      cf_s3_origin_favicon_cache_policy_id        = aws_cloudfront_cache_policy.reliant-sandbox-cf-s3-origin-cache-policy.id
      lae_maintenance_and_redirects_function_name = "${local.common_name_prefix}-test-app4-lae-maintenance-and-redirects-fn"
      is_external_domain                   = false
      cf_custom_error_response = [{
        error_caching_min_ttl = "10"
        error_code            = "404"
        response_code         = "404"
        response_page_path    = "/index.html"
      }]
      additional_origins_map = {
        api_gateway = {
          # Updated to point to newly created HTTP API Gateway domain (test HTTP API)
          domain_name = "${aws_apigatewayv2_api.test_http.id}.execute-api.${local.aws_region}.amazonaws.com"
          custom_origin_config = {
            http_port              = 80
            https_port             = 443
            origin_protocol_policy = "https-only"
            origin_ssl_protocols   = ["TLSv1.2"]
          }
          origin_custom_headers = [{
            name  = "x-cf-secret"
            value = "demossr"
          }]
        }
      }
      additional_ordered_cache_behaviors = [
        {
          path_pattern           = "/static/cc/*"
          target_origin_id       = "app_bucket"
          viewer_protocol_policy = "redirect-to-https"
          allowed_methods        = ["GET", "HEAD"]
          cached_methods         = ["GET", "HEAD"]
          compress               = true
          use_forwarded_values   = false
          cache_policy_id        = aws_cloudfront_cache_policy.reliant-sandbox-cf-s3-origin-cache-policy.id
          origin_request_policy_id = null
        },
        {
          path_pattern             = "/ssr/cc"
          target_origin_id         = "api_gateway"
          viewer_protocol_policy   = "redirect-to-https"
          allowed_methods          = ["GET", "HEAD", "OPTIONS", "PUT", "POST", "PATCH", "DELETE"]
          cached_methods           = ["GET", "HEAD"]
          compress                 = true
          use_forwarded_values     = false
          cache_policy_id          = data.aws_cloudfront_cache_policy.caching_disabled.id
          origin_request_policy_id = data.aws_cloudfront_origin_request_policy.all_viewer_except_host_header.id
        },
        {
          path_pattern                = "/ssr/cc/*"
          target_origin_id            = "api_gateway"
          viewer_protocol_policy      = "redirect-to-https"
          allowed_methods             = ["GET", "HEAD", "OPTIONS", "PUT", "POST", "PATCH", "DELETE"]
          cached_methods              = ["GET", "HEAD"]
          compress                    = true
          use_forwarded_values        = false
          cache_policy_id             = data.aws_cloudfront_cache_policy.caching_disabled.id
          origin_request_policy_id    = data.aws_cloudfront_origin_request_policy.all_viewer_except_host_header.id
        }
      ]
    }
  ]

  create_gateway_vpc_endpoints = {
    vpc_id          = data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.vpc_id
    route_table_ids = [data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.vpc_default_route_table_id]
    service_names   = ["s3"]
  }

  create_interface_vpc_endpoints = {
    vpc_id              = data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.vpc_id
    private_dns_enabled = true
    subnet_ids          = values(data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.core_app_subnets)
    service_names       = ["secretsmanager", "sns", "logs"] //e.g. ssm, secretsmanager, logs
  }


  create_cognito_pools = [{
    app_module               = "${local.brand}-oam"
    auto_verified_attributes = ["email"]
    email_sending_account    = "DEVELOPER"
    source_email_arn         = aws_ses_email_identity.reliant_oam_cognito_from_email.arn
    from_email_address       = local.reliant_oam_cognito_messaging_config.cognito_from_email
    reply_to_email_address   = local.reliant_oam_cognito_messaging_config.reply_to_email_address
    email_subject            = local.reliant_oam_cognito_messaging_config.cognito_email_verification_subject
    email_message            = local.reliant_oam_cognito_messaging_config.cognito_email_verification_message
    invitation_email_subject = local.reliant_oam_cognito_messaging_config.cognito_email_invitation_subject
    invitation_email_message = local.reliant_oam_cognito_messaging_config.cognito_email_invitation_message
    invitation_sms_message   = local.reliant_oam_cognito_messaging_config.cognito_sms_invitation_message
    lambda_config = {
      user_migration      = local.reliant_oam_cognito_messaging_config.is_cognito_trigger_enabled ? local.reliant_oam_cognito_messaging_config.user_migration_function : null
      post_authentication = local.reliant_oam_cognito_messaging_config.is_cognito_trigger_enabled ? local.reliant_oam_cognito_messaging_config.post_authentication_function : null
    }
    string_schemas = [
      {
        attribute_data_type      = "String"
        developer_only_attribute = false
        mutable                  = true
        name                     = "email"
        required                 = true

        string_attribute_constraints = {
          min_length = 1
          max_length = 2048
        }
      },
      {
        attribute_data_type      = "String"
        developer_only_attribute = false
        mutable                  = true
        name                     = "person_bp"
        required                 = false

        string_attribute_constraints = {
          min_length = 1
          max_length = 256
        }
      },
    ]
    recovery_mechanisms = [
      {
        name     = "verified_email"
        priority = 1
      }
    ]
    },
    {
      app_module               = "${local.brand}-oam-poc1"
      auto_verified_attributes = ["email"]
      email_sending_account    = "DEVELOPER"
      source_email_arn         = aws_ses_email_identity.reliant_oam_cognito_from_email.arn
      from_email_address       = local.reliant_oam_poc1_cognito_messaging_config.cognito_from_email
      reply_to_email_address   = local.reliant_oam_poc1_cognito_messaging_config.reply_to_email_address
      email_subject            = local.reliant_oam_poc1_cognito_messaging_config.cognito_email_verification_subject
      email_message            = local.reliant_oam_poc1_cognito_messaging_config.cognito_email_verification_message
      invitation_email_subject = local.reliant_oam_poc1_cognito_messaging_config.cognito_email_invitation_subject
      invitation_email_message = local.reliant_oam_poc1_cognito_messaging_config.cognito_email_invitation_message
      invitation_sms_message   = local.reliant_oam_poc1_cognito_messaging_config.cognito_sms_invitation_message
      lambda_config = {
        user_migration      = local.reliant_oam_poc1_cognito_messaging_config.is_cognito_trigger_enabled ? local.reliant_oam_poc1_cognito_messaging_config.user_migration_function : null
        post_authentication = local.reliant_oam_poc1_cognito_messaging_config.is_cognito_trigger_enabled ? local.reliant_oam_poc1_cognito_messaging_config.post_authentication_function : null
      }

      string_schemas = [
        {
          attribute_data_type      = "String"
          developer_only_attribute = false
          mutable                  = true
          name                     = "email"
          required                 = true

          string_attribute_constraints = {
            min_length = 1
            max_length = 2048
          }
        },
        {
          attribute_data_type      = "String"
          developer_only_attribute = false
          mutable                  = true
          name                     = "person_bp"
          required                 = false

          string_attribute_constraints = {
            min_length = 1
            max_length = 256
          }
        },
      ]
      recovery_mechanisms = [
        {
          name     = "verified_email"
          priority = 1
        }
      ]

    },
    { app_module               = "${local.brand}-oam-poc2"
      auto_verified_attributes = ["email"]
      email_sending_account    = "DEVELOPER"
      source_email_arn         = aws_ses_email_identity.reliant_oam_cognito_from_email.arn
      from_email_address       = local.reliant_oam_poc2_cognito_messaging_config.cognito_from_email
      reply_to_email_address   = local.reliant_oam_poc2_cognito_messaging_config.reply_to_email_address
      email_subject            = local.reliant_oam_poc2_cognito_messaging_config.cognito_email_verification_subject
      email_message            = local.reliant_oam_poc2_cognito_messaging_config.cognito_email_verification_message
      invitation_email_subject = local.reliant_oam_poc2_cognito_messaging_config.cognito_email_invitation_subject
      invitation_email_message = local.reliant_oam_poc2_cognito_messaging_config.cognito_email_invitation_message
      invitation_sms_message   = local.reliant_oam_poc2_cognito_messaging_config.cognito_sms_invitation_message
      lambda_config = {
        user_migration      = local.reliant_oam_poc2_cognito_messaging_config.is_cognito_trigger_enabled ? local.reliant_oam_poc2_cognito_messaging_config.user_migration_function : null
        post_authentication = local.reliant_oam_poc2_cognito_messaging_config.is_cognito_trigger_enabled ? local.reliant_oam_poc2_cognito_messaging_config.post_authentication_function : null
      }

      string_schemas = [
        {
          attribute_data_type      = "String"
          developer_only_attribute = false
          mutable                  = true
          name                     = "email"
          required                 = true

          string_attribute_constraints = {
            min_length = 1
            max_length = 2048
          }
        },
        {
          attribute_data_type      = "String"
          developer_only_attribute = false
          mutable                  = true
          name                     = "person_bp"
          required                 = false

          string_attribute_constraints = {
            min_length = 1
            max_length = 256
          }
        },
      ]
      recovery_mechanisms = [
        {
          name     = "verified_email"
          priority = 1
        }
      ]
  }]
}

####################
# Create SES sender email identity for Cognito
####################
resource "aws_ses_email_identity" "reliant_oam_cognito_from_email" {
  email = local.reliant_oam_cognito_messaging_config.cognito_from_email
}

####################
# Cache policy to be used with CloudFront for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "reliant-sandbox-cf-s3-origin-cache-policy" {
  name        = "${local.common_name_prefix}-reliant-sandbox-cf-s3-origin-cache-policy"
  comment     = "${local.app_display_name} Cloudfront cache policy for S3 Ops Assets and Static Assets origins"
  default_ttl = 1800
  max_ttl     = 1800
  min_ttl     = 1800
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip   = true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

data "aws_cloudfront_cache_policy" "caching_disabled" {
  name = "Managed-CachingDisabled"
}

data "aws_cloudfront_origin_request_policy" "all_viewer_except_host_header" {
  name = "Managed-AllViewerExceptHostHeader"
}

# Temp code below for POC
####################
# Create s3 Bucket for signup static assests for east 
####################
module "test_static_assests_s3" {
  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"

  bucket_id                       = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-test-sa-sm"
  versioning_configuration_status = "Enabled"
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-test-sa-sm"
      OWResourceName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-test-sa-sm"
  })
}



data "aws_iam_policy_document" "nrg_pci_aws_datasync_s3_access" {
  version = "2012-10-17"

  statement {
    sid = "S3AccessForAWSDatasync"

    actions = concat(
      local.s3_list_bucket_actions,
      local.s3_aws_datasync_actions
    )

    resources = [
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-test-sa-sm*",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-test-sa-sm*/*"
    ]

  }

}


####################
# Create s3 Bucket for mcp static assests
####################
module "mcp_assets_s3" {
  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
 
  bucket_id                       = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-mcp-assets"
  versioning_configuration_status = "Enabled"
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-mcp-assets"
      OWResourceName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-mcp-assets"
  })
   }  
####################
# Create s3 Bucket folder for registry artifact
####################
resource "aws_s3_object" "registry_folder" {
  bucket       = module.mcp_assets_s3.bucket_id
  key          = "registry/"
  content_type = "application/x-directory"
}





####################
# Invoke Module to create AWS Datasync Agent ec2 IAM Role.
####################
module "aws_datasync_s3_access_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-nrg-pci-aws-datasync-s3-access-iam-role-${local.environment}-poc"
  role_description = "IAM Role for s3 access to AWS Datasync"

  trusted_arns = [
    "datasync.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_PCI_AWS_Datasync_s3_Access = data.aws_iam_policy_document.nrg_pci_aws_datasync_s3_access.json
  }
}

data "aws_iam_policy_document" "reliant_sandbox_lambda_execution_role_additional_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBRead"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:table/Cognito*"
    ]
  }

  statement {
    sid     = "DynamoDBWrite"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:table/Cognito*"
    ]
  }

  statement {
    sid     = "DynamoDBManage"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:table/Cognito*"
    ]
  }

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:parameter/app/*"
    ]
  }

  statement {
    sid     = "CognitoUserPoolRead"
    effect  = "Allow"
    actions = local.cognito_read_actions
    resources = [
      for cognito_user_pool_id in module.reliant_oam_sandbox_application.cognito_user_pool_ids :
      "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:userpool/${cognito_user_pool_id}"
    ]
  }

  statement {
    sid     = "CognitoUserPoolWrite"
    effect  = "Allow"
    actions = local.cognito_write_actions
    resources = [
      for cognito_user_pool_id in module.reliant_oam_sandbox_application.cognito_user_pool_ids :
      "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:userpool/${cognito_user_pool_id}"
    ]
  }

  statement {
    sid     = "sesSendMailRoles"
    effect  = "Allow"
    actions = local.ses_mail_actions
    resources = [
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:identity/${local.reliant_oam_cognito_messaging_config.cognito_from_email}",
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:identity/${local.reliant_oam_poc1_cognito_messaging_config.cognito_from_email}",
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:identity/${local.reliant_oam_poc2_cognito_messaging_config.cognito_from_email}",
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:identity/*"
    ]
  }
  statement {
    sid     = "ses"
    effect  = "Allow"
    actions = local.ses_actions
    resources = [
      "*"
      /* "arn:aws:ses:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:identity/*",
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:template/*" */
    ]
  }

}

## -----------------------------------------------------------------------------
# New REST API Gateway (Edge-optimized) for sandbox POC
# -----------------------------------------------------------------------------
resource "aws_api_gateway_rest_api" "sb_test2" {
  name        = "nrg-reliant-sandbox-sb-test2-api-apigw"
  description = "Sandbox REST API test2"
  endpoint_configuration {
    types = ["REGIONAL"]
  }
  tags = local.common_tags
}

## Minimal root ANY method + mock integration (placeholder); extend as needed

/*resource "aws_api_gateway_resource" "sb_test2_root" {
  rest_api_id = aws_api_gateway_rest_api.sb_test2.id
  parent_id   = aws_api_gateway_rest_api.sb_test2.root_resource_id
  path_part   = "health"
}

resource "aws_api_gateway_method" "sb_test2_health_get" {
  rest_api_id   = aws_api_gateway_rest_api.sb_test2.id
  resource_id   = aws_api_gateway_resource.sb_test2_root.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "sb_test2_health_get" {
  rest_api_id             = aws_api_gateway_rest_api.sb_test2.id
  resource_id             = aws_api_gateway_resource.sb_test2_root.id
  http_method             = aws_api_gateway_method.sb_test2_health_get.http_method
  type                    = "MOCK"
  request_templates       = { "application/json" = jsonencode({ statusCode = 200 }) }
  passthrough_behavior    = "WHEN_NO_MATCH"
  content_handling        = "CONVERT_TO_TEXT"
}

resource "aws_api_gateway_method_response" "sb_test2_health_get" {
  rest_api_id = aws_api_gateway_rest_api.sb_test2.id
  resource_id = aws_api_gateway_resource.sb_test2_root.id
  http_method = aws_api_gateway_method.sb_test2_health_get.http_method
  status_code = "200"
}

resource "aws_api_gateway_integration_response" "sb_test2_health_get" {
  rest_api_id = aws_api_gateway_rest_api.sb_test2.id
  resource_id = aws_api_gateway_resource.sb_test2_root.id
  http_method = aws_api_gateway_method.sb_test2_health_get.http_method
  status_code = aws_api_gateway_method_response.sb_test2_health_get.status_code
  response_templates = {
    "application/json" = jsonencode({ ok = true })
  }
}

resource "aws_api_gateway_deployment" "sb_test2" {
  depends_on  = [aws_api_gateway_integration_response.sb_test2_health_get]
  rest_api_id = aws_api_gateway_rest_api.sb_test2.id
  triggers = {
    redeploy_hash = sha1(join(",", [aws_api_gateway_integration_response.sb_test2_health_get.status_code]))
  }
}*/

# -----------------------------------------------------------------------------
# New HTTP API Gateway (API Gateway v2) for CloudFront origin
# -----------------------------------------------------------------------------
resource "aws_apigatewayv2_api" "test_http" {
  name          = "nrg-reliant-sandbox-test-http-apigw"
  protocol_type = "HTTP"
  cors_configuration {
    allow_origins = ["*"]
    allow_methods = ["GET"]
    allow_headers = ["*"]
  }
  tags = local.common_tags
}

resource "aws_apigatewayv2_stage" "test_http_prod" {
  api_id      = aws_apigatewayv2_api.test_http.id
  name        = "prod"
  auto_deploy = true
  tags        = local.common_tags
}

# Placeholder IAM role reference; adjust if additional perms required
data "aws_iam_role" "svc_lambda_exec" {
  name = "svc-reliant-lambda-execution-role-sandbox"
}