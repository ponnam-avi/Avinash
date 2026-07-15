####################
# Get Terraform state from infrastructure-reliant-dev workspace
####################
data "terraform_remote_state" "reliant_dev_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-reliant-dev"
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
# Get Terraform State from reliant-online-enrollment-dev Workspace
####################
data "terraform_remote_state" "reliant_online_enrollment_dev_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "reliant-online-enrollment-dev"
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
  source = "app.terraform.io/nrg-digital/digital-oe-oam-app/aws"
  app_display_name                                     = local.app_display_name
  company_name                                         = local.company
  brand_name                                           = local.brand
  zone_prefix                                          = local.zone_prefix
  aws_account_id                                       = local.aws_account_id.reliant
  environment                                          = local.environment
  ccoe_naming_standards                                = local.ccoe_naming_standards
  common_tags                                          = local.common_tags
  common_name_prefix                                   = local.common_name_prefix
  aws_region                                           = local.aws_region
  cross_acct_role_policy_type                          = local.policy_type
  private_zone_id                                      = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.reliant_dev_private_zone_id
  create_sam_artifacts_bucket                          = false
  resources_for_secrets_manager_access_policy          = ["arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.reliant}:secret:secrets/kv/app/*"]
  resources_for_parameter_store_access_policy          = ["arn:aws:ssm:${local.aws_region}:${local.aws_account_id.reliant}:parameter/app/*"]
  app_lambda_execution_role_inline_policies_additional = { "${title(local.brand)}_LambdaExecAdditional_Access" = data.aws_iam_policy_document.reliant_lambda_execution_role_additional_access.json }
  create_lambda_at_edge_execution_role                 = true
  create_oe_artifacts_bucket                           = false
  create_common_creds                                  = false
  create_sns_topics                                    = local.create_sns_topics
  # OE API Gateways
  create_api_gateways                   = local.public_api_gateways
  create_api_gw_external_custom_domains = local.public_api_gateway_external_custom_domains
  cf_waf_acl_arn                        = module.digital_cloudfront_wafv2_acl.waf_acl_arn
  create_static_assets_cloudfronts = [{
    cloudfront_app_name                  = "oam"
    site_domain_name                     = local.external_sites.oam.domain_name
    external_acm_cert_arn                = aws_acm_certificate.dev_oam_reliant_com_cert.arn
    s3_ops_config_folder                 = local.s3_reliant_oam_ops_config_folder
    s3_static_assets_bucket_name         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-oam-sa"
    website_config_index_suffix          = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.reliant-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.reliant-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.reliant-cf-s3-origin-cache-policy.id
    is_external_domain                   = true
    cf_custom_error_response = [{
      error_caching_min_ttl = "10"
      error_code            = "404"
      response_code         = "404"
      response_page_path    = "/index.html"
    }]
    alb_with_contextpath = {
      "partner-demand-response-alb" = {
        alb_name           = "partner-demand-response"
        subnet_ids         = values(data.terraform_remote_state.reliant_dev_infrastructure_workspace.outputs.app_network_app_subnets)
        security_group_ids = [data.terraform_remote_state.reliant_online_enrollment_dev_workspace.outputs.app_security_group]
        context_path       = []
        target_group_config = {
          "nrg-digital-partner-dmd-resp-tg" = {
            target_group_name = "nrg-digital-partner-dmd-resp-tg"
            target_group_port = 80
            vpc_id            = data.terraform_remote_state.reliant_dev_infrastructure_workspace.outputs.vpc_id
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

  }]
  create_gateway_vpc_endpoints = {
    vpc_id          = data.terraform_remote_state.reliant_dev_infrastructure_workspace.outputs.vpc_id
    route_table_ids = [data.terraform_remote_state.reliant_dev_infrastructure_workspace.outputs.vpc_default_route_table_id]
    service_names   = ["s3"]
  }

}

####################
# AWS Managed CloudFront policies used in additional_ordered_cache_behaviors
####################
data "aws_cloudfront_cache_policy" "caching_disabled" {
  name = "Managed-CachingDisabled"
}

data "aws_cloudfront_origin_request_policy" "all_viewer_except_host_header" {
  name = "Managed-AllViewerExceptHostHeader"
}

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
    enable_accept_encoding_gzip   = true
    cookies_config {
      cookie_behavior = "whitelist"
      cookies {
        items = ["reliant_business", "reliant_state", "language", "loggedInUser", "isLoggedIn", "tdspCookie", "swapEligible", "isCustomer"]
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

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.reliant}:function:*"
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


resource "aws_s3_object" "app_sam_artifacts_folders" {
  for_each     = local.sam_bucket_folder_paths
  bucket       = data.terraform_remote_state.reliant_dev_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = each.value
  content_type = "application/x-directory"
}

####################
# Create IAM Policy Document for NRG Dev Ops Bucket to allow access from lambda_at_edge_execution_role  
####################
data "aws_iam_policy_document" "s3_ops_assets_policy_doc" {
  statement {
    sid     = "s3OpsAssetsReadAccess"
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
    sid     = "AllowCloudFrontServicePrincipalOAM"
    actions = local.s3_getobject_actions
    resources = [
      "arn:aws:s3:::${module.reliant_application.s3_ops_bucket_id}/${local.s3_reliant_oam_ops_config_folder}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:SourceArn"
      values   = [module.reliant_application.cloudfront_distribution_arns[0]]
    }
  }

}

## TEST Comment...
resource "aws_s3_bucket_policy" "s3_digital_ops_assets_policy" {
  bucket     = module.reliant_application.s3_ops_bucket_id
  policy     = data.aws_iam_policy_document.s3_ops_assets_policy_doc.json
  depends_on = [module.reliant_application]
}