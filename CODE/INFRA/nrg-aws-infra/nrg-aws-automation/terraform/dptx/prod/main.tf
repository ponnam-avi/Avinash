####################
# Get Terraform state from infrastructure-dptx-prod workspace
####################
data "terraform_remote_state" "infrastructure_dptx" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-dptx-prod"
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
      name = "infrastructure-nrg-shared-network-prod"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace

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
# Get Terraform State from nrg-shared-ssl-certs Workspace
####################
data "terraform_remote_state" "nrg_shared_ssl_certs_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-shared-ssl-certs"
    }
  }
} 

module "dptx_application" {
  source = "../../nrg-digital-commons/modules/nrg-digital-brand-oe-oam-app"

  app_display_name                            = local.app_display_name
  company_name                                = local.company
  brand_name                                  = local.brand
  zone_prefix                                 = local.zone_prefix
  aws_account_id                              = local.aws_account_id.dptx
  environment                                 = local.environment
  ccoe_naming_standards                       = local.ccoe_naming_standards
  common_tags                                 = local.common_tags
  common_name_prefix                          = local.common_name_prefix
  aws_region                                  = local.aws_region
  cross_acct_role_policy_type                 = local.policy_type
  private_zone_id                             = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.dptx_east_prod_private_zone_id
  resources_for_secrets_manager_access_policy = ["arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.dptx}:secret:secrets/kv/app/*"]
  app_lambda_execution_role_inline_policies_additional = {"${title(local.brand)}_LambdaExecAdditional_Access" = data.aws_iam_policy_document.dptx_lambda_execution_role_additional_access.json}
  lambda_at_edge_execution_role_arn           = module.lambda_at_edge_execution_role.role_arn
  create_lambda_at_edge_execution_role        = false
  create_sns_topics                           = local.create_sns_topics

  # OE API Gateways
  #create_api_gateways = ["${local.oe_api_gw_domain_name}", "${local.oam_api_gw_domain_name}"]
  create_api_gateways = local.public_api_gateways
  create_api_gw_external_custom_domains = local.public_api_gateway_external_custom_domains
  cf_waf_acl_arn = module.digital_cloudfront_wafv2_acl.waf_acl_arn

  create_static_assets_cloudfronts = [{
    cloudfront_app_name                  = "shop"
    site_domain_name                     = local.external_sites.shop.domain_name
    external_acm_cert_arn                = aws_acm_certificate.shop_discountpowertx_com_cert.arn
    s3_ops_config_folder                 = local.s3_dptx_shop_ops_config_folder
    s3_static_assets_bucket_name         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-shop-static-assets"
    website_config_index_suffix          = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.dptx-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.dptx-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.dptx-cf-s3-origin-cache-policy.id

    cf_custom_error_response = [{
      error_caching_min_ttl = "10"
      error_code            = "404"
      response_code         = "404"
      response_page_path    = "/index.html"
    }]
    
    additional_ordered_cache_behaviors = [
      {
        path_pattern           = "/tx/*"
        target_origin_id       = "app_bucket"
        viewer_protocol_policy = "redirect-to-https"

        allowed_methods      = ["GET", "HEAD", "OPTIONS"]
        cached_methods       = ["GET", "HEAD"]
        compress             = true
        use_forwarded_values = false
        cache_policy_id      = aws_cloudfront_cache_policy.dptx-cf-s3-origin-cache-policy.id

        lambda_function_association = {
          # Valid keys: viewer-request, origin-request, viewer-response, origin-response
          viewer-request = {
            lambda_arn   = module.lae_maintenance_and_redirects["shop_aocb"].qualified_arn
            include_body = false
          }
          origin-request = {
            lambda_arn   = module.lae_index_rewrite["shop_aocb"].qualified_arn
            include_body = false
          }
          origin-response = {
            lambda_arn = module.lae_add_security_headers["shop_aocb"].qualified_arn
          }
        }
      }
    ]
    }, {
    cloudfront_app_name                  = "signup"
    site_domain_name                     = local.external_sites.signup.domain_name
    external_acm_cert_arn                = aws_acm_certificate.signup_discountpowertx_com_cert.arn
    s3_ops_config_folder                 = local.s3_dptx_signup_ops_config_folder
    s3_static_assets_bucket_name         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-signup-static-assets"
    website_config_index_suffix          = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.dptx-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.dptx-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.dptx-cf-s3-origin-cache-policy.id

    cf_custom_error_response = [{
      error_caching_min_ttl = "10"
      error_code            = "404"
      response_code         = "404"
      response_page_path    = "/index.html"
    }]
        
    additional_ordered_cache_behaviors = [
      {
        path_pattern           = "/tx/*"
        target_origin_id       = "app_bucket"
        viewer_protocol_policy = "redirect-to-https"

        allowed_methods      = ["GET", "HEAD", "OPTIONS"]
        cached_methods       = ["GET", "HEAD"]
        compress             = true
        use_forwarded_values = false
        cache_policy_id      = aws_cloudfront_cache_policy.dptx-cf-s3-origin-cache-policy.id

        lambda_function_association = {

          # Valid keys: viewer-request, origin-request, viewer-response, origin-response
          viewer-request = {
            lambda_arn   = module.lae_maintenance_and_redirects["signup_aocb"].qualified_arn
            include_body = false
          }
          origin-request = {
            lambda_arn   = module.lae_index_rewrite["signup_aocb"].qualified_arn
            include_body = false
          }
          origin-response = {
            lambda_arn = module.lae_add_security_headers["signup_aocb"].qualified_arn
          }
        }
      }]

    }, {
    cloudfront_app_name                  = "oam"
    site_domain_name                     = local.external_sites.oam.domain_name
    external_acm_cert_arn                = aws_acm_certificate.oam_discountpowertx_com_cert.arn
    s3_ops_config_folder                 = local.s3_dptx_oam_ops_config_folder
    s3_static_assets_bucket_name         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-oam-static-assets"
    website_config_index_suffix          = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.dptx-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.dptx-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.dptx-cf-s3-origin-cache-policy.id
    cf_custom_error_response = [{
      error_caching_min_ttl = "10"
      error_code            = "404"
      response_code         = "404"
      response_page_path    = "/index.html"
    }]
    
    }, 
  ]

  create_gateway_vpc_endpoints = {
    vpc_id          = data.terraform_remote_state.infrastructure_dptx.outputs.vpc_id
    route_table_ids = [data.terraform_remote_state.infrastructure_dptx.outputs.vpc_default_route_table_id]
    service_names   = ["s3"]
  }

  create_interface_vpc_endpoints = {
    vpc_id              = data.terraform_remote_state.infrastructure_dptx.outputs.vpc_id
    private_dns_enabled = true
    subnet_ids          = values(data.terraform_remote_state.infrastructure_dptx.outputs.vpc_endpoint_subnets)
    service_names       = ["ssm", "secretsmanager", "sns", "logs"] //e.g. ssm, secretsmanager, logs
  }


#   create_cognito_pools = [{
#     app_module               = "${local.brand}-oam"
#     auto_verified_attributes = ["email"]
#     email_sending_account    = "DEVELOPER"
#     source_email_arn         = aws_ses_email_identity.dptx_oam_cognito_from_email.arn
#     from_email_address       = local.dptx_oam_cognito_messaging_config.cognito_from_email
#     reply_to_email_address   = local.dptx_oam_cognito_messaging_config.reply_to_email_address
#     #email_subject            = local.dptx_oam_cognito_messaging_config.cognito_email_verification_subject
#     #email_message            = local.dptx_oam_cognito_messaging_config.cognito_email_verification_message
#     #invitation_email_subject = local.dptx_oam_cognito_messaging_config.cognito_email_invitation_subject
#     #invitation_email_message = local.dptx_oam_cognito_messaging_config.cognito_email_invitation_message
#     #invitation_sms_message   = local.dptx_oam_cognito_messaging_config.cognito_sms_invitation_message
    
#     lambda_config = {
#       pre_authentication  = local.dptx_oam_cognito_messaging_config.is_cognito_trigger_enabled ? local.dptx_oam_cognito_messaging_config.pre_authentication_function : null
#       post_authentication = local.dptx_oam_cognito_messaging_config.is_cognito_trigger_enabled ? local.dptx_oam_cognito_messaging_config.post_authentication_function : null
#       custom_message      = local.dptx_oam_cognito_messaging_config.is_cognito_trigger_enabled ? local.dptx_oam_cognito_messaging_config.custom_message_function : null
#       post_confirmation   = local.dptx_oam_cognito_messaging_config.is_cognito_trigger_enabled ? local.dptx_oam_cognito_messaging_config.post_confirmation_function : null

#     }
#     string_schemas = [
#       {
#         attribute_data_type      = "String"
#         developer_only_attribute = false
#         mutable                  = true
#         name                     = "email"
#         required                 = true

#         string_attribute_constraints = {
#           min_length = 1
#           max_length = 2048
#         }
#       },
#       {
#         attribute_data_type      = "String"
#         developer_only_attribute = false
#         mutable                  = true
#         name                     = "person_bp"
#         required                 = false

#         string_attribute_constraints = {
#           min_length = 1
#           max_length = 256
#         }
#       },
#       {
#         attribute_data_type      = "String"
#         developer_only_attribute = false
#         mutable                  = true
#         name                     = "reset_password"
#         required                 = false

#         string_attribute_constraints = {
#           min_length = 1
#           max_length = 256
#         }
#       },
#     ]
#     recovery_mechanisms = [
#       {
#         name     = "verified_email"
#         priority = 1
#       }
#     ]
#   }]
}

####################
# Create SES sender email identity for Cognito
####################
# resource "aws_ses_email_identity" "dptx_oam_cognito_from_email" {
#   email = local.dptx_oam_cognito_messaging_config.cognito_from_email
# }

####################
# Cache policy to be used with CloudFront for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "dptx-cf-s3-origin-cache-policy" {
  name        = "${local.common_name_prefix}-dptx-cf-s3-origin-cache-policy"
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
        items = ["dptx_business", "dptx_state", "language","loggedInUser", "isLoggedIn", "tdspCookie", "swapEligible", "isCustomer"]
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
    DPTX_LAE_CloudWatch_Logs_Access        = data.aws_iam_policy_document.lae_cloudwatch_logs_access_policy_doc.json
  }
}


data "aws_iam_policy_document" "dptx_lambda_execution_role_additional_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBRead"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.dptx}:table/Cognito*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.dptx}:table/OAM*"
    ]
  }

  statement {
    sid     = "DynamoDBWrite"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.dptx}:table/Cognito*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.dptx}:table/OAM*"
    ]
  }

  statement {
    sid     = "DynamoDBManage"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.dptx}:table/Cognito*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.dptx}:table/OAM*"
    ]
  }

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [      
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.dptx}:parameter/app/*"
    ]
  }

  statement {
    sid     = "SQSManage"
    effect  = "Allow"
    actions = local.sqs_manage_actions
    resources = [
      "arn:aws:sqs:${local.aws_region}:${local.aws_account_id.dptx}:*"
    ] 
  }

  statement {
    sid     = "SNSPublish"
    effect  = "Allow"
    actions = local.sns_topic_actions
    resources = [
      "arn:aws:sns:${local.aws_region}:${local.aws_account_id.dptx}:*"
    ]
  }

  # statement {
  #   sid     = "CognitoUserPoolRead"
  #   effect  = "Allow"
  #   actions = local.cognito_read_actions
  #   resources = [
  #     for cognito_user_pool_id in module.dptx_application.cognito_user_pool_ids :
  #     "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.dptx}:userpool/${cognito_user_pool_id}"      
  #   ]
  # }

  # statement {
  #   sid     = "CognitoUserPoolWrite"
  #   effect  = "Allow"
  #   actions = local.cognito_write_actions
  #   resources = [
  #     for cognito_user_pool_id in module.dptx_application.cognito_user_pool_ids :
  #     "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.dptx}:userpool/${cognito_user_pool_id}"      
  #   ]
  # }

  # statement {
  #   sid     = "sesSendMailRoles"
  #   effect  = "Allow"
  #   actions = local.ses_mail_actions
  #   resources = [      
  #     "arn:aws:ses:${local.aws_region}:${local.aws_account_id.dptx}:identity/${local.dptx_oam_cognito_messaging_config.cognito_from_email}",
  #     "arn:aws:ses:${local.aws_region}:${local.aws_account_id.dptx}:identity/*"
  #   ]
  # }
  # statement {
  #   sid     = "ses"
  #   effect  = "Allow"
  #   actions = local.ses_actions
  #   resources = [
  #     "*"
  #     /* "arn:aws:ses:${local.aws_region}:${local.aws_account_id.dptx}:identity/*",
  #     "arn:aws:ses:${local.aws_region}:${local.aws_account_id.dptx}:template/*" */
  #   ]
  # }

}

####################
# Create policy documents for cloudwatch logs
####################
data "aws_iam_policy_document" "dptx_cloudwatch_log_access" {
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
# module "dptx_userpool_migration_role" {
#   source           = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
#   role_name        = "svc-dptx-userpool-migration-role-${local.environment}"
#   role_description = "DPTX Userpool Migration Role"
#   trusted_arns = [
#     "cognito-idp.amazonaws.com"
#   ]
#   policy_type          = local.policy_type
#   inline_policies = {
#     DPTX_Cognito_Cloudwatch_Access = data.aws_iam_policy_document.dptx_cloudwatch_log_access.json
#   }
# }


####################
# Cloudwatch access for edge lambda
####################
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