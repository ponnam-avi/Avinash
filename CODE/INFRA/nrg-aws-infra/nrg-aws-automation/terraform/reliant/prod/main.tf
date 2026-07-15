####################
# Get Terraform state from infrastructure-reliant-prod workspace
####################
data "terraform_remote_state" "reliant_prod_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-reliant-prod"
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
# Get Terraform State from reliant-online-enrollment-prod Workspace
####################
data "terraform_remote_state" "reliant_online_enrollment_prod_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "reliant-online-enrollment-prod"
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

module "reliant_application" {
  source = "../../nrg-digital-commons/modules/nrg-digital-brand-oe-oam-app"

  app_display_name                            = local.app_display_name
  company_name                                = local.company
  brand_name                                  = local.brand
  zone_prefix                                 = local.zone_prefix
  aws_account_id                              = local.aws_account_id.reliant
  environment                                 = local.environment
  ccoe_naming_standards                       = local.ccoe_naming_standards
  common_tags                                 = local.common_tags
  common_name_prefix                          = local.common_name_prefix
  aws_region                                  = local.aws_region
  cross_acct_role_policy_type                 = local.policy_type
  private_zone_id                             = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.reliant_prod_private_zone_id
  create_sam_artifacts_bucket                 = false
  resources_for_secrets_manager_access_policy = ["arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.reliant}:secret:secrets/kv/app/*"]
  resources_for_parameter_store_access_policy = ["arn:aws:ssm:${local.aws_region}:${local.aws_account_id.reliant}:parameter/app/*"]
  app_lambda_execution_role_inline_policies_additional = {"${title(local.brand)}_LambdaExecAdditional_Access" = data.aws_iam_policy_document.reliant_lambda_execution_role_additional_access.json}
  create_lambda_at_edge_execution_role        = true
  create_oe_artifacts_bucket                  = false
  create_common_creds                         = false

  # Create SNS Topics
  create_sns_topics  = local.create_sns_topics

  # OE API Gateways
  create_api_gateways = local.public_api_gateways
  create_api_gw_external_custom_domains = local.public_api_gateway_external_custom_domains
  cf_waf_acl_arn = module.digital_cloudfront_wafv2_acl.waf_acl_arn
  
  create_static_assets_cloudfronts = [{

    cloudfront_app_name                  = "oam"
    site_domain_name                     = local.external_sites.oam.domain_name
    external_acm_cert_arn                = aws_acm_certificate.oam_reliant_com_cert.arn
    s3_ops_config_folder                 = local.s3_reliant_oam_ops_config_folder
    s3_static_assets_bucket_name         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-oam-sa"
    website_config_index_suffix          = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.reliant-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.reliant-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.reliant-cf-s3-origin-cache-policy.id
    cf_custom_error_response = [{
      error_caching_min_ttl = "10"
      error_code            = "404"
      response_code         = "404"
      response_page_path    = "/index.html"
    }]
    }
  ]

  create_gateway_vpc_endpoints = {
    vpc_id          = data.terraform_remote_state.reliant_prod_infrastructure_workspace.outputs.vpc_id
    route_table_ids = [data.terraform_remote_state.reliant_prod_infrastructure_workspace.outputs.vpc_default_route_table_id]
    service_names   = ["s3"]
  }

  # create_cognito_pools = [{
  #   app_module               = "${local.brand}-oam"
  #   auto_verified_attributes = ["email"]
  #   email_sending_account    = "DEVELOPER"
  #   source_email_arn         = aws_ses_email_identity.reliant_oam_cognito_from_email.arn
  #   from_email_address       = local.reliant_oam_cognito_messaging_config.cognito_from_email
  #   reply_to_email_address   = local.reliant_oam_cognito_messaging_config.reply_to_email_address
  #   #email_subject            = local.reliant_oam_cognito_messaging_config.cognito_email_verification_subject
  #   #email_message            = local.reliant_oam_cognito_messaging_config.cognito_email_verification_message
  #   #invitation_email_subject = local.reliant_oam_cognito_messaging_config.cognito_email_invitation_subject
  #   #invitation_email_message = local.reliant_oam_cognito_messaging_config.cognito_email_invitation_message
  #   #invitation_sms_message   = local.reliant_oam_cognito_messaging_config.cognito_sms_invitation_message
    
  #   lambda_config = {
  #     pre_authentication  = local.reliant_oam_cognito_messaging_config.is_cognito_trigger_enabled ? local.reliant_oam_cognito_messaging_config.pre_authentication_function : null
  #     post_authentication = local.reliant_oam_cognito_messaging_config.is_cognito_trigger_enabled ? local.reliant_oam_cognito_messaging_config.post_authentication_function : null
  #     custom_message      = local.reliant_oam_cognito_messaging_config.is_cognito_trigger_enabled ? local.reliant_oam_cognito_messaging_config.custom_message_function : null
  #     post_confirmation   = local.reliant_oam_cognito_messaging_config.is_cognito_trigger_enabled ? local.reliant_oam_cognito_messaging_config.post_confirmation_function : null

  #   }
  #   string_schemas = [
  #     {
  #       attribute_data_type      = "String"
  #       developer_only_attribute = false
  #       mutable                  = true
  #       name                     = "email"
  #       required                 = true

  #       string_attribute_constraints = {
  #         min_length = 1
  #         max_length = 2048
  #       }
  #     },
  #     {
  #       attribute_data_type      = "String"
  #       developer_only_attribute = false
  #       mutable                  = true
  #       name                     = "person_bp"
  #       required                 = false

  #       string_attribute_constraints = {
  #         min_length = 1
  #         max_length = 256
  #       }
  #     },
  #     {
  #       attribute_data_type      = "String"
  #       developer_only_attribute = false
  #       mutable                  = true
  #       name                     = "reset_password"
  #       required                 = false

  #       string_attribute_constraints = {
  #         min_length = 1
  #         max_length = 256
  #       }
  #     },
  #   ]
  #   recovery_mechanisms = [
  #     {
  #       name     = "verified_email"
  #       priority = 1
  #     }
  #   ]
  #   }]
}

####################
# Create SES sender email identity for Cognito
####################
# resource "aws_ses_email_identity" "reliant_oam_cognito_from_email" {
#   email = local.reliant_oam_cognito_messaging_config.cognito_from_email
# }

####################
# Cache policy to be used with CloudFront for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "reliant-cf-s3-origin-cache-policy" {
  name        = "${local.common_name_prefix}-oam-cf-s3-origin-cache-policy"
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
        items = ["reliant_business", "reliant_state", "language","loggedInUser", "isLoggedIn", "tdspCookie", "swapEligible", "isCustomer"]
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

data "aws_iam_policy_document" "reliant_lambda_execution_role_additional_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBRead"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant}:table/Cognito*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant}:table/Oam*"
    ]
  }

  statement {
    sid     = "DynamoDBWrite"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant}:table/Cognito*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant}:table/Oam*"
    ]
  }

  statement {
    sid     = "DynamoDBManage"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant}:table/Cognito*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant}:table/Oam*"
    ]
  }

  # statement {
  #   sid     = "CognitoUserPoolRead"
  #   effect  = "Allow"
  #   actions = local.cognito_read_actions
  #   resources = [
  #     for cognito_user_pool_id in module.reliant_application.cognito_user_pool_ids :
  #     "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.reliant}:userpool/${cognito_user_pool_id}"      
  #   ]
  # }

  # statement {
  #   sid     = "CognitoUserPoolWrite"
  #   effect  = "Allow"
  #   actions = local.cognito_write_actions
  #   resources = [
  #     for cognito_user_pool_id in module.reliant_application.cognito_user_pool_ids :
  #     "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.reliant}:userpool/${cognito_user_pool_id}"      
  #   ]
  # }

  statement {
    sid     = "sesSendMailRoles"
    effect  = "Allow"
    actions = local.ses_mail_actions
    resources = [      
      # "arn:aws:ses:${local.aws_region}:${local.aws_account_id.reliant}:identity/${local.reliant_oam_cognito_messaging_config.cognito_from_email}",
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.reliant}:identity/*"
    ]
  }
  statement {
    sid     = "ses"
    effect  = "Allow"
    actions = local.ses_actions
    resources = [
      "*"
    ]
  }

}

####################
# Create policy documents for cloudwatch logs
####################
data "aws_iam_policy_document" "reliant_cloudwatch_log_access" {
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
# module "reliant_userpool_migration_role" {
#   source           = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
#   role_name        = "svc-reliant-userpool-migration-role-${local.environment}"
#   role_description = "Reliant Userpool Migration Role"
#   trusted_arns = [
#     "cognito-idp.amazonaws.com"
#   ]
#   policy_type          = local.policy_type
#   inline_policies = {
#     Reliant_Cognito_Cloudwatch_Access = data.aws_iam_policy_document.reliant_cloudwatch_log_access.json
#   }
# }

resource "aws_s3_object" "app_sam_artifacts_folders" {
  for_each = local.sam_bucket_folder_paths
  bucket       = data.terraform_remote_state.reliant_prod_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${each.value}"
  content_type = "application/x-directory"
}

####################
# Create IAM Policy Document for NRG Prod Ops Bucket to allow access from lambda_at_edge_execution_role  
####################
data "aws_iam_policy_document" "s3_ops_assets_policy_doc" {
  statement {
    sid = "s3OpsAssetsReadAccess"

    actions = local.s3_read_actions

    resources = [
      "arn:aws:s3:::${module.reliant_application.s3_ops_bucket_id}/*"
    ]
    principals {
      type        = "AWS"
      identifiers = [module.reliant_application.lambda_at_edge_execution_role_arn]

    }
  }

  statement {
    sid = "AllowCloudFrontServicePrincipalOAM"

    actions = local.s3_getobject_actions

    resources = [
      "arn:aws:s3:::${module.reliant_application.s3_ops_bucket_id}/${local.s3_reliant_oam_ops_config_folder}/*"
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:SourceArn"
      values    = [module.reliant_application.cloudfront_distribution_arns[0]]
    }
  }
  
}


resource "aws_s3_bucket_policy" "s3_digital_ops_assets_policy" {
  bucket    = module.reliant_application.s3_ops_bucket_id
  policy = data.aws_iam_policy_document.s3_ops_assets_policy_doc.json
  depends_on = [ module.reliant_application ]
}