####################
# Get Terraform state from infrastructure-de-dev workspace
####################
data "terraform_remote_state" "infrastructure_de" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-de-dev"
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
      name = "infrastructure-nrg-shared-network-dev"
    }
  }
}

####################
# Get Terraform State from terraform-cloud-user Workspace
####################
data "terraform_remote_state" "nrg_shared_tooling_digital_home_prod_image_builder_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-shared-tooling-digital-home-prod-image-builder"
    }
  }
}


#####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
#####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_core_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}
####################
# Get Terraform State from terraform-cloud-user Workspace
####################
data "terraform_remote_state" "terraform_cloud_user_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "terraform-cloud-user"
    }
  }
}
####################
# Create s3 Bucket for signup static assests for east 
####################
module "de_signup_east_static_assests_s3" {
  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"

  bucket_id                       = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-east-signup-static-assets"
  versioning_configuration_status = "Enabled"
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-east-signup-static-assets"
      OWResourceName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-east-signup-static-assets"
  })
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "de_signup_east_static_assests_s3" {
  bucket = module.de_signup_east_static_assests_s3.bucket_id
  policy = data.aws_iam_policy_document.s3_static_assets_policy_docs_signup.json
}

resource "aws_cloudfront_origin_access_control" "east_signup_app_cloudfront_oacs" {
  name                              = "${module.de_signup_east_static_assests_s3.bucket_id}-s3-${local.aws_region}-amznws"
  description                       = "OAC for east signup Static assets bucket to be used at Cloudfront"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

####################
# Create s3 Bucket for signup2 static assests for east 
####################
module "de_signup2_east_static_assests_s3" {
  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"

  bucket_id                       = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-east-signup2-static-assets"
  versioning_configuration_status = "Enabled"
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-east-signup2-static-assets"
      OWResourceName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-east-signup2-static-assets"
  })
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "de_signup2_east_static_assests_s3" {
  bucket = module.de_signup2_east_static_assests_s3.bucket_id
  policy = data.aws_iam_policy_document.s3_static_assets_policy_docs_signup2.json
}

resource "aws_cloudfront_origin_access_control" "east_signup2_app_cloudfront_oacs" {
  name                              = "${module.de_signup2_east_static_assests_s3.bucket_id}-s3-${local.aws_region}-amznws"
  description                       = "OAC for east signup2 Static assets bucket to be used at Cloudfront"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

/* TODO: Commenting this as terraform doesn't support lambda OAC as of 4/14/2024. Creating this OAC from console and hardcoading the ID in origin for now. 
resource "aws_cloudfront_origin_access_control" "cloudfront_lambda_access_oacs" {
  name                              = "${local.common_name_prefix}-lambda-${local.aws_region}-amznws"
  description                       = "OAC for lambda function urls to be used at Cloudfront"
  origin_access_control_origin_type = "lambda"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}
*/

module "de_application" {
  source = "../../nrg-digital-commons/modules/nrg-digital-brand-oe-oam-app"

  app_display_name                            = local.app_display_name
  company_name                                = local.company
  brand_name                                  = local.brand
  zone_prefix                                 = local.zone_prefix
  aws_account_id                              = local.aws_account_id.de
  environment                                 = local.environment
  ccoe_naming_standards                       = local.ccoe_naming_standards
  common_tags                                 = local.common_tags
  common_name_prefix                          = local.common_name_prefix
  aws_region                                  = local.aws_region
  cross_acct_role_policy_type                 = local.policy_type
  private_zone_id                             = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.de_dev_private_zone_id
  resources_for_secrets_manager_access_policy = ["arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.de}:secret:secrets/kv/app/*"]
  app_lambda_execution_role_inline_policies_additional = {"${title(local.brand)}_LambdaExecAdditional_Access" = data.aws_iam_policy_document.de_lambda_execution_role_additional_access.json}
  lambda_at_edge_execution_role_arn           = module.lambda_at_edge_execution_role.role_arn
  create_lambda_at_edge_execution_role        = false
  create_sns_topics                           = local.sns_topics

  # OE API Gateways
  create_api_gateways = ["${local.oe_api_gw_domain_name}", "${local.oam_api_gw_domain_name}"]

  create_sqs_queues = [{
    sqs_name                     = "forgot-username"
    queue_delay_seconds          = "0"
	  visibility_timeout_seconds   = "300"
    max_message_size             = "1048576"
   }]
  create_static_assets_cloudfronts = [{
    cloudfront_app_name                  = "shop"
    site_domain_name                     = local.shop_site_domain_name
    s3_ops_config_folder                 = local.s3_de_shop_ops_config_folder
    s3_static_assets_bucket_name         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-shop-static-assets"  //awu1-s3-dev-de-shop-static-assets
    website_config_index_suffix          = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id

    cf_custom_error_response = [{
      error_caching_min_ttl = "10"
      error_code            = "404"
      response_code         = "200"
      response_page_path    = "/index.html"
    }]
    website_config_index_suffix = "index.html"

    additional_ordered_cache_behaviors = [
      {
        path_pattern           = "/tx/*"
        target_origin_id       = "app_bucket"
        viewer_protocol_policy = "redirect-to-https"

        allowed_methods      = ["GET", "HEAD", "OPTIONS"]
        cached_methods       = ["GET", "HEAD"]
        compress             = true
        use_forwarded_values = false
        cache_policy_id      = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id

        lambda_function_association = {
          # Valid keys: viewer-request, origin-request, viewer-response, origin-response
          viewer-request = {
            lambda_arn   = module.lae_maintenance_and_redirects["shop_tx_aocb"].qualified_arn
            include_body = false
          }
          origin-request = {
            lambda_arn   = module.lae_index_rewrite["shop_tx_aocb"].qualified_arn
            include_body = false
          }
          origin-response = {
            lambda_arn = module.lae_add_security_headers["shop_tx_aocb"].qualified_arn
          }
        }
      },
      {
        path_pattern           = "/usn/*"
        target_origin_id       = "app_bucket"
        viewer_protocol_policy = "redirect-to-https"

        allowed_methods      = ["GET", "HEAD", "OPTIONS"]
        cached_methods       = ["GET", "HEAD"]
        compress             = true
        use_forwarded_values = false
        cache_policy_id      = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
      

        lambda_function_association = {

          # Valid keys: viewer-request, origin-request, viewer-response, origin-response
          viewer-request = {
            lambda_arn   = module.lae_maintenance_and_redirects["shop_usn_aocb"].qualified_arn
            include_body = false
          }
          origin-request = {
            lambda_arn   = module.lae_index_rewrite["shop_usn_aocb"].qualified_arn
            include_body = false
          }
          origin-response = {
            lambda_arn = module.lae_add_security_headers["shop_usn_aocb"].qualified_arn
          }
        }
    },
      {
        path_pattern           = "/agent-login"
        target_origin_id       = "app_bucket"
        viewer_protocol_policy = "redirect-to-https"

        allowed_methods      = ["HEAD", "DELETE", "POST", "GET", "OPTIONS", "PUT", "PATCH"]
        cached_methods       = ["HEAD", "GET"]
        compress             = true
        use_forwarded_values = false
        cache_policy_id      = data.aws_cloudfront_cache_policy.cf_managed_caching_disabled_cache_policy.id                
        lambda_function_association = {

          # Valid keys: viewer-request, origin-request, viewer-response, origin-response
          viewer-request = {
            lambda_arn   = aws_lambda_function.lae_cf_post_handler_function.qualified_arn
            include_body = true
          }
          origin-request = {
            lambda_arn   = module.lae_index_rewrite["shop_aocb"].qualified_arn
            include_body = false
          }
          origin-response = {
            lambda_arn = module.lae_add_security_headers["shop_aocb"].qualified_arn
          }
        }
    }]
    }, {
    cloudfront_app_name                  = "shop2"
    site_domain_name                     = local.shop2_site_domain_name
    s3_ops_config_folder                 = local.s3_de_shop2_ops_config_folder
    s3_static_assets_bucket_name         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-shop2-static-assets"
    website_config_index_suffix          = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id

    cf_custom_error_response = [{
      error_caching_min_ttl = "10"
      error_code            = "404"
      response_code         = "200"
      response_page_path    = "/index.html"
    }]
    website_config_index_suffix = "index.html"

    additional_ordered_cache_behaviors = [
      {
        path_pattern           = "/tx/*"
        target_origin_id       = "app_bucket"
        viewer_protocol_policy = "redirect-to-https"

        allowed_methods      = ["GET", "HEAD", "OPTIONS"]
        cached_methods       = ["GET", "HEAD"]
        compress             = true
        use_forwarded_values = false
        cache_policy_id      = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id

        lambda_function_association = {
          # Valid keys: viewer-request, origin-request, viewer-response, origin-response
          viewer-request = {
            lambda_arn   = module.lae_maintenance_and_redirects["shop2_tx_aocb"].qualified_arn
            include_body = false
          }
          origin-request = {
            lambda_arn   = module.lae_index_rewrite["shop2_tx_aocb"].qualified_arn
            include_body = false
          }
          origin-response = {
            lambda_arn = module.lae_add_security_headers["shop2_tx_aocb"].qualified_arn
          }
        }
      },
      {
        path_pattern           = "/usn/*"
        target_origin_id       = "app_bucket"
        viewer_protocol_policy = "redirect-to-https"

        allowed_methods      = ["GET", "HEAD", "OPTIONS"]
        cached_methods       = ["GET", "HEAD"]
        compress             = true
        use_forwarded_values = false
        cache_policy_id      = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
      

        lambda_function_association = {

          # Valid keys: viewer-request, origin-request, viewer-response, origin-response
          viewer-request = {
            lambda_arn   = module.lae_maintenance_and_redirects["shop2_usn_aocb"].qualified_arn
            include_body = false
          }
          origin-request = {
            lambda_arn   = module.lae_index_rewrite["shop2_usn_aocb"].qualified_arn
            include_body = false
          }
          origin-response = {
            lambda_arn = module.lae_add_security_headers["shop2_usn_aocb"].qualified_arn
          }
        }
    },
      {
        path_pattern           = "/agent-login"
        target_origin_id       = "app_bucket"
        viewer_protocol_policy = "redirect-to-https"

        allowed_methods      = ["HEAD", "DELETE", "POST", "GET", "OPTIONS", "PUT", "PATCH"]
        cached_methods       = ["HEAD", "GET"]
        compress             = true
        use_forwarded_values = false
        cache_policy_id      = data.aws_cloudfront_cache_policy.cf_managed_caching_disabled_cache_policy.id                
        lambda_function_association = {

          # Valid keys: viewer-request, origin-request, viewer-response, origin-response
          viewer-request = {
            lambda_arn   = aws_lambda_function.lae_cf_post_handler_function_shop2.qualified_arn
            include_body = true
          }
          origin-request = {
            lambda_arn   = module.lae_index_rewrite["shop2_aocb"].qualified_arn
            include_body = false
          }
          origin-response = {
            lambda_arn = module.lae_add_security_headers["shop2_aocb"].qualified_arn
          }
        }
    }]
    },{
    cloudfront_app_name                  = "signup"
    site_domain_name                     = local.signup_site_domain_name
    s3_ops_config_folder                 = local.s3_de_signup_ops_config_folder
    s3_static_assets_bucket_name         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-tx-signup-static-assets"
    website_config_index_suffix          = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id

    cf_custom_error_response = [{
      error_caching_min_ttl = "10"
      error_code            = "404"
      response_code         = "200"
      response_page_path    = "/index.html"
    }]
    website_config_index_suffix = "index.html"
    additional_origins_map = {
      "east_app_bucket" = {
        origin_access_control_id = aws_cloudfront_origin_access_control.east_signup_app_cloudfront_oacs.id
        domain_name              = module.de_signup_east_static_assests_s3.bucket_regional_domain_name
      }
    }
    additional_ordered_cache_behaviors = [
      {
        path_pattern           = "/tx/*"
        target_origin_id       = "app_bucket"
        viewer_protocol_policy = "redirect-to-https"

        allowed_methods      = ["GET", "HEAD", "OPTIONS"]
        cached_methods       = ["GET", "HEAD"]
        compress             = true
        use_forwarded_values = false
        cache_policy_id      = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id

        lambda_function_association = {

          # Valid keys: viewer-request, origin-request, viewer-response, origin-response
          viewer-request = {
            lambda_arn   = module.lae_maintenance_and_redirects["signup_tx_aocb"].qualified_arn
            include_body = false
          }
          origin-request = {
            lambda_arn   = module.lae_index_rewrite["signup_tx_aocb"].qualified_arn
            include_body = false
          }
          origin-response = {
            lambda_arn = module.lae_add_security_headers["signup_tx_aocb"].qualified_arn
          }
        }
      },
      {
        path_pattern           = "/usn/*"
        target_origin_id       = "east_app_bucket"
        viewer_protocol_policy = "redirect-to-https"

        allowed_methods      = ["GET", "HEAD", "OPTIONS"]
        cached_methods       = ["GET", "HEAD"]
        compress             = true
        use_forwarded_values = false
        cache_policy_id      = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
        lambda_function_association = {

          # Valid keys: viewer-request, origin-request, viewer-response, origin-response
          viewer-request = {
            lambda_arn   = module.lae_maintenance_and_redirects["signup_usn_ab"].qualified_arn
            include_body = false
          }
          origin-request = {
            lambda_arn   = module.lae_index_rewrite["signup_usn_ab"].qualified_arn
            include_body = false
          }
          origin-response = {
            lambda_arn = module.lae_add_security_headers["signup_usn_ab"].qualified_arn
          }
        }
    }]
    }, {
    cloudfront_app_name                  = "signup2"
    site_domain_name                     = local.signup2_site_domain_name
    s3_ops_config_folder                 = local.s3_de_signup2_ops_config_folder
    s3_static_assets_bucket_name         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-tx-signup2-static-assets"
    website_config_index_suffix          = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id

    cf_custom_error_response = [{
      error_caching_min_ttl = "10"
      error_code            = "404"
      response_code         = "200"
      response_page_path    = "/index.html"
    }]
    website_config_index_suffix = "index.html"
    additional_origins_map = {
      "east_app_bucket" = {
        origin_access_control_id = aws_cloudfront_origin_access_control.east_signup2_app_cloudfront_oacs.id
        domain_name              = module.de_signup2_east_static_assests_s3.bucket_regional_domain_name
      }
    }
    additional_ordered_cache_behaviors = [
      {
        path_pattern           = "/tx/*"
        target_origin_id       = "app_bucket"
        viewer_protocol_policy = "redirect-to-https"

        allowed_methods      = ["GET", "HEAD", "OPTIONS"]
        cached_methods       = ["GET", "HEAD"]
        compress             = true
        use_forwarded_values = false
        cache_policy_id      = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id

        lambda_function_association = {

          # Valid keys: viewer-request, origin-request, viewer-response, origin-response
          viewer-request = {
            lambda_arn   = module.lae_maintenance_and_redirects["signup2_tx_ab"].qualified_arn
            include_body = false
          }
          origin-request = {
            lambda_arn   = module.lae_index_rewrite["signup2_tx_ab"].qualified_arn
            include_body = false
          }
          origin-response = {
            lambda_arn = module.lae_add_security_headers["signup2_tx_ab"].qualified_arn 
          }
        }
      },
      {
        path_pattern           = "/usn/*"
        target_origin_id       = "east_app_bucket"
        viewer_protocol_policy = "redirect-to-https"

        allowed_methods      = ["GET", "HEAD", "OPTIONS"]
        cached_methods       = ["GET", "HEAD"]
        compress             = true
        use_forwarded_values = false
        cache_policy_id      = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
        lambda_function_association = {

          # Valid keys: viewer-request, origin-request, viewer-response, origin-response
          viewer-request = {
            lambda_arn   = module.lae_maintenance_and_redirects["signup2_usn_ab"].qualified_arn
            include_body = false
          }
          origin-request = {
            lambda_arn   = module.lae_index_rewrite["signup2_usn_ab"].qualified_arn
            include_body = false
          }
          origin-response = {
            lambda_arn = module.lae_add_security_headers["signup2_usn_ab"].qualified_arn
          }
        }
    }]

    }, {
    cloudfront_app_name                  = "oam"
    site_domain_name                     = local.oam_site_domain_name
    s3_ops_config_folder                 = local.s3_de_oam_ops_config_folder
    s3_static_assets_bucket_name         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-tx-oam-static-assets"
    website_config_index_suffix          = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_custom_error_response = [{
      error_caching_min_ttl = "10"
      error_code            = "404"
      response_code         = "404"
      response_page_path    = "/index.html"
    }]
    website_config_index_suffix = "index.html"
    }, { 
    cloudfront_app_name                  = "account"
    site_domain_name                     = local.account_site_domain_name
    s3_ops_config_folder                 = local.s3_de_account_ops_config_folder
    s3_static_assets_bucket_name         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-east-account-static-assets"
    website_config_index_suffix          = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_custom_error_response = [{
      error_caching_min_ttl = "10"
      error_code            = "404"
      response_code         = "404"
      response_page_path    = "/index.html"
    }]
    website_config_index_suffix = "index.html"
  }, {
    cloudfront_app_name                  = "account2"
    site_domain_name                     = local.account2_site_domain_name
    s3_ops_config_folder                 = local.s3_de_account2_ops_config_folder
    s3_static_assets_bucket_name         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-east-account2-static-assets"
    website_config_index_suffix          = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.de-cf-s3-origin-cache-policy.id
    cf_custom_error_response = [{
      error_caching_min_ttl = "10"
      error_code            = "404"
      response_code         = "404"
      response_page_path    = "/index.html"
    }]
    website_config_index_suffix = "index.html"
  }]

  create_gateway_vpc_endpoints = {
    vpc_id          = data.terraform_remote_state.infrastructure_de.outputs.vpc_id
    route_table_ids = [data.terraform_remote_state.infrastructure_de.outputs.vpc_default_route_table_id]
    service_names   = ["s3"]
  }

  create_interface_vpc_endpoints = {
    vpc_id              = data.terraform_remote_state.infrastructure_de.outputs.vpc_id
    private_dns_enabled = true
    subnet_ids          = values(data.terraform_remote_state.infrastructure_de.outputs.vpc_endpoint_subnets)
    service_names       = ["ssm", "secretsmanager", "sns", "logs"] //e.g. ssm, secretsmanager, logs
  }

  create_cognito_pools = [{
    app_module               = "${local.brand}-tx-oam"
    auto_verified_attributes = ["email"]
    email_sending_account    = "DEVELOPER"
    source_email_arn         = aws_ses_email_identity.de_tx_oam_cognito_from_email.arn
    from_email_address       = local.de_tx_oam_cognito_messaging_config.cognito_from_email
    reply_to_email_address   = local.de_tx_oam_cognito_messaging_config.reply_to_email_address
    #email_subject            = local.de_tx_oam_cognito_messaging_config.cognito_email_verification_subject
    #email_message            = local.de_tx_oam_cognito_messaging_config.cognito_email_verification_message
    #invitation_email_subject = local.de_tx_oam_cognito_messaging_config.cognito_email_invitation_subject
    #invitation_email_message = local.de_tx_oam_cognito_messaging_config.cognito_email_invitation_message
    #invitation_sms_message   = local.de_tx_oam_cognito_messaging_config.cognito_sms_invitation_message
    
    lambda_config = {
      pre_authentication  = local.de_tx_oam_cognito_messaging_config.is_cognito_trigger_enabled ? local.de_tx_oam_cognito_messaging_config.pre_authentication_function : null
      post_authentication = local.de_tx_oam_cognito_messaging_config.is_cognito_trigger_enabled ? local.de_tx_oam_cognito_messaging_config.post_authentication_function : null
      custom_message      = local.de_tx_oam_cognito_messaging_config.is_cognito_trigger_enabled ? local.de_tx_oam_cognito_messaging_config.custom_message_function : null
      post_confirmation   = local.de_tx_oam_cognito_messaging_config.is_cognito_trigger_enabled ? local.de_tx_oam_cognito_messaging_config.post_confirmation_function : null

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
      {
        attribute_data_type      = "String"
        developer_only_attribute = false
        mutable                  = true
        name                     = "reset_password"
        required                 = false

        string_attribute_constraints = {
          min_length = 1
          max_length = 256
        }
      },
      {
        attribute_data_type      = "String"
        developer_only_attribute = false
        mutable                  = true
        name                     = "aliasEmail"
        required                 = false

        string_attribute_constraints = {
          min_length = 1
          max_length = 2048
        }
      },
      {
        attribute_data_type      = "String"
        developer_only_attribute = false
        mutable                  = true
        name                     = "wasMigrated"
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
    }, {
    app_module               = "${local.brand}-east-account"
    auto_verified_attributes = ["email"]
    email_sending_account    = "DEVELOPER"
    source_email_arn         = aws_ses_email_identity.de_east_account_cognito_from_email.arn
    from_email_address       = local.de_east_account_cognito_messaging_config.cognito_from_email
    reply_to_email_address   = local.de_east_account_cognito_messaging_config.reply_to_email_address
    #email_subject            = local.de_east_account_cognito_messaging_config.cognito_email_verification_subject
    #email_message            = local.de_east_account_cognito_messaging_config.cognito_email_verification_message
    #invitation_email_subject = local.de_east_account_cognito_messaging_config.cognito_email_invitation_subject
    #invitation_email_message = local.de_east_account_cognito_messaging_config.cognito_email_invitation_message
    #invitation_sms_message   = local.de_east_account_cognito_messaging_config.cognito_sms_invitation_message
    
    lambda_config = {
      pre_authentication  = local.de_east_account_cognito_messaging_config.is_cognito_trigger_enabled ? local.de_east_account_cognito_messaging_config.pre_authentication_function : null
      post_authentication = local.de_east_account_cognito_messaging_config.is_cognito_trigger_enabled ? local.de_east_account_cognito_messaging_config.post_authentication_function : null
      custom_message      = local.de_east_account_cognito_messaging_config.is_cognito_trigger_enabled ? local.de_east_account_cognito_messaging_config.custom_message_function : null 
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
resource "aws_ses_email_identity" "de_tx_oam_cognito_from_email" {
  email = local.de_tx_oam_cognito_messaging_config.cognito_from_email
}

####################
# Create SES sender email identity for Cognito
####################
resource "aws_ses_email_identity" "de_east_account_cognito_from_email" {
  email = local.de_east_account_cognito_messaging_config.cognito_from_email
}

####################
# Cache policy to be used with CloudFront for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "de-cf-s3-origin-cache-policy" {
  name        = "${local.common_name_prefix}-de-cf-s3-origin-cache-policy"
  comment     = "${local.app_display_name} Cloudfront cache policy for S3 Ops Assets and Static Assets origins"
  default_ttl = 1800
  max_ttl     = 1800
  min_ttl     = 1800
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "whitelist"
      cookies {
        items = ["de_business", "de_state", "language","loggedInUser", "isLoggedIn", "tdspCookie", "swapEligible", "isCustomer"]
      }
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "all"
    }
  }
}

data "aws_iam_policy_document" "s3_static_assets_policy_docs_signup" {
  /*  statement {
    sid = "${local.app_display_name}ShopS3WWWPolicy"
    actions = local.s3_getobject_actions
    effect = "Allow"
    resources = ["${module.de_signup_east_static_assests_s3.arn}/*"]
    principals {
      type        = "*"
      identifiers = ["*"]
    }
    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [module.de_application.app_vpc_gateway_endpoint_id["s3"]]
    }
  } */
  statement {
    sid     = "CloudFrontAccessGet"
    actions = local.s3_getobject_actions
    effect  = "Allow"
    resources = [
      "${module.de_signup_east_static_assests_s3.arn}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.de_application.cloudfront_distribution_arns_map["signup"]]
    }
  }
  statement {
    sid     = "CloudFrontAccessGetandList"
    actions = local.s3_listbucket_actions
    effect  = "Allow"
    resources = [
      "${module.de_signup_east_static_assests_s3.arn}"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.de_application.cloudfront_distribution_arns_map["signup"]]
    }
  }
}

data "aws_iam_policy_document" "s3_static_assets_policy_docs_signup2" {
  /*  statement {
    sid = "${local.app_display_name}ShopS3WWWPolicy"
    actions = local.s3_getobject_actions
    effect = "Allow"
    resources = ["${module.de_signup2_east_static_assests_s3.arn}/*"]
    principals {
      type        = "*"
      identifiers = ["*"]
    }
    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [module.de_application.app_vpc_gateway_endpoint_id["s3"]]
    }
  } */
  statement {
    sid     = "CloudFrontAccessGet"
    actions = local.s3_getobject_actions
    effect  = "Allow"
    resources = [
      "${module.de_signup2_east_static_assests_s3.arn}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.de_application.cloudfront_distribution_arns_map["signup2"]]
    }
  }
  statement {
    sid     = "CloudFrontAccessGetandList"
    actions = local.s3_listbucket_actions
    effect  = "Allow"
    resources = [
      "${module.de_signup2_east_static_assests_s3.arn}"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.de_application.cloudfront_distribution_arns_map["signup2"]]
    }
  }
}

module "lambda_at_edge_execution_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"

  role_name        = "svc-${local.company}-${local.brand}-lambda-at-edge-execution-role-${local.environment}"
  role_description = "${local.app_display_name} Lambda@Edge Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]

  policy_type = local.policy_type
  inline_policies = {
    DE_LAE_CloudWatch_Logs_Access        = data.aws_iam_policy_document.lae_cloudwatch_logs_access_policy_doc.json
  }
}


data "aws_iam_policy_document" "de_lambda_execution_role_additional_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBRead"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de}:table/Cognito*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de}:table/OAM*"
    ]
  }

  statement {
    sid     = "DynamoDBWrite"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de}:table/Cognito*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de}:table/OAM*"
    ]
  }

  statement {
    sid     = "DynamoDBManage"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de}:table/Cognito*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de}:table/OAM*"
    ]
  }

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [      
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.de}:parameter/app/*"
    ]
  }

  statement {
    sid     = "CognitoUserPoolRead"
    effect  = "Allow"
    actions = local.cognito_read_actions
    resources = [
      for cognito_user_pool_id in module.de_application.cognito_user_pool_ids :
      "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.de}:userpool/${cognito_user_pool_id}"      
    ]
  }

  statement {
    sid     = "CognitoUserPoolWrite"
    effect  = "Allow"
    actions = local.cognito_write_actions
    resources = [
      for cognito_user_pool_id in module.de_application.cognito_user_pool_ids :
      "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.de}:userpool/${cognito_user_pool_id}"      
    ]
  }

  statement {
    sid     = "sesSendMailRoles"
    effect  = "Allow"
    actions = local.ses_mail_actions
    resources = [      
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.de}:identity/${local.de_tx_oam_cognito_messaging_config.cognito_from_email}",
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.de}:identity/${local.de_east_account_cognito_messaging_config.cognito_from_email}",
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.de}:identity/*"
    ]
  }
  statement {
    sid     = "ses"
    effect  = "Allow"
    actions = local.ses_actions
    resources = [
      "*"
      /* "arn:aws:ses:${local.aws_region}:${local.aws_account_id.de}:identity/*",
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.de}:template/*" */
    ]
  }
   statement {
    sid     = "sqs"
    effect  = "Allow"
    actions = local.sqs_message_actions
    resources = [
      "arn:aws:sqs:${local.aws_region}:${local.aws_account_id.de}:*"
    ]
  }
 }

####################
# Create policy documents for cloudwatch logs
####################
data "aws_iam_policy_document" "de_cloudwatch_log_access" {
  version = "2012-10-17"
  statement {
    sid     = "CloudWatchLogManage"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      "*"
    ]
  }
}

###################
# IAM Role for userpool migration 
###################
module "de_userpool_migration_role" {
  source           = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  role_name        = "svc-de-userpool-migration-role-${local.environment}"
  role_description = "DE Userpool Migration Role"
  trusted_arns = [
    "cognito-idp.amazonaws.com"
  ]
  policy_type          = local.policy_type
  inline_policies = {
    DE_Cognito_Cloudwatch_Access = data.aws_iam_policy_document.de_cloudwatch_log_access.json
  }
}


####################
# Get reference to the secret for app_common_creds
####################
data "aws_secretsmanager_secret_version" "app_common_creds_secret_version" {
  secret_id = module.de_application.app_common_creds_secret_name[0]
}

data "aws_cloudfront_cache_policy" "cf_managed_caching_disabled_cache_policy" {
  name = "Managed-CachingDisabled"
}

data "aws_cloudfront_origin_request_policy" "cf_managed_all_viewer_except_host_header_origin_request_policy" {
  name = "Managed-AllViewerExceptHostHeader"
}

data "aws_iam_policy_document" "lae_cloudwatch_logs_access_policy_doc" {
  version = "2012-10-17"

  statement {
    sid     = "CloudWatchAccess"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      "arn:aws:logs:*:*:*"
    ]
  }
}

data "aws_iam_policy_document" "de_oam_api_alerts_sns_topic_policy_doc" {
  version = "2012-10-17"
  statement {
    sid    = "SNSAccessToDEOGGCloudAPIAlerts"
    effect = "Allow"
    actions = local.sns_topic_actions

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceOwner"

      values = [
        local.aws_account_id.de
      ]
    }

    resources = ["${aws_sns_topic.de_oam_api_alerts_sns_topic.arn}"]
    principals {
      type        = "AWS"
      identifiers = ["*"]
    }
  }
}

####################
# SNS notifications for the DE-AGG-OAM-CLOUD API's alerts
####################
resource "aws_sns_topic" "de_oam_api_alerts_sns_topic" {
  name = "${local.de_oam_api_alerts_sns_topic}"
}

resource "aws_sns_topic_policy" "de_oam_api_alerts_sns_topic" {
  arn = aws_sns_topic.de_oam_api_alerts_sns_topic.arn
  policy = data.aws_iam_policy_document.de_oam_api_alerts_sns_topic_policy_doc.json
}

####################
# Invoke Module to create DE Dynamo DB Role
####################
module "de_datalakes_dynamo_db_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-${local.company}-datalake-eda-dynamodb-access-${local.environment}"
  role_description = "${local.app_display_name} Datalake Dynamo DB Role"

  trusted_arns = [
    local.datalake_iam_role_arn
  ]
  policy_type          = "AWS"
  inline_policies = {
    DE_Dev_Dynamo_DB_Access         = data.aws_iam_policy_document.de_dynamo_db_read_access.json
  }
}

####################
# Create Instance Profile
####################
resource "aws_iam_instance_profile" "fireengine_app" {
  name = "${local.common_name_prefix}-instance-profile"
  role = module.fireengine_ec2_iam_role_dev.role_name
}

####################
# Invoke Module to create DE Fireengine ec2 IAM Role
####################
module "fireengine_ec2_iam_role_dev" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-de-fireengine-ec2-iam-role-${local.environment}"
  role_description = "DE Fireengine ec2 IAM Role"

  trusted_arns = [
    "ec2.amazonaws.com",
    "backup.amazonaws.com"
  ]
  policy_type          = local.policy_type
   
  inline_policies = {        
    DE_Dev_Fireengine_s3_Access             = data.aws_iam_policy_document.de_fireengine_s3_bucket_policy.json
    DE_Dev_Fireengine_Cloudwatch_Access     = data.aws_iam_policy_document.de_fireengine_ec2_cloudwatch_access.json
  }  
}

####################
# Create s3 Bucket object to upload fireengine configuration files.
###################
 resource "aws_s3_object" "upload_fireengine_config_files" {
  for_each = fileset("${path.module}/config", "**")
  bucket   = module.de_application.s3_sam_bucket_id
  key      = "fireengine/config/${each.value}"
  source   = "${path.module}/config/${each.value}"
  etag     = filemd5("${path.module}/config/${each.value}")
}

resource "aws_s3_object" "codedeploy_application_folder" {
  bucket       = module.de_application.s3_sam_bucket_id
  acl          = "private"
  for_each     = toset(local.s3_codedeploy_applicaton)
  key          = "fireengine/application/${each.value}/"
  content_type = "application/x-directory"
}

####################
# Origin Access Control to be used at CloudFront to serve the static files from S3 bucket. 
####################
resource "aws_cloudfront_origin_access_control" "de_fireengine_cf_oac" {
  name                              = "${module.de_application.s3_ops_bucket_id}-s3-${local.aws_region}-amazonaws"
  description                       = "OAC for Digital OPs bucket to be used at DE fireengine Cloud Front"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

####################
# Create s3 Bucket object to upload shop tx and usn configuration files.
###################

resource "aws_s3_object" "de_shop_tx_ops_folder" {
  bucket       = module.de_application.s3_ops_bucket_id
  acl          = "private"
  key          = "${local.s3_de_shop_tx_ops_config_folder}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "de_shop_usn_ops_folder" {
  bucket       = module.de_application.s3_ops_bucket_id
  acl          = "private"
  key          = "${local.s3_de_shop_usn_ops_config_folder}/"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket object to upload signup tx and usn configuration files.
###################

resource "aws_s3_object" "de_signup_tx_ops_folder" {
  bucket       = module.de_application.s3_ops_bucket_id
  acl          = "private"
  key          = "${local.s3_de_signup_tx_ops_config_folder}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "de_signup_usn_ops_folder" {
  bucket       = module.de_application.s3_ops_bucket_id
  acl          = "private"
  key          = "${local.s3_de_signup_usn_ops_config_folder}/"
  content_type = "application/x-directory"
}