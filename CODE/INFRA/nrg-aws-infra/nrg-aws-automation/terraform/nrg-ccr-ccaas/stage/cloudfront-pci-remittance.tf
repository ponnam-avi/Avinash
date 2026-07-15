
data "aws_cloudfront_origin_request_policy" "all_viewer_except_host_header" {
  name = "Managed-AllViewerExceptHostHeader"
}

data "aws_cloudfront_origin_request_policy" "cors_s3_origin" {
  name = "Managed-CORS-S3Origin"
}

data "aws_cloudfront_cache_policy" "caching_disabled" {
  name = "Managed-CachingDisabled"
}

####################
# Cache policy to be used with CloudFront for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "pci_cf_default_cache_policy" {
  name        = "${local.common_name_prefix}-pci-cf-default-cache-policy"
  comment     = "PCI CloudFront default cache policy"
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

####################
# Origin Access Control to be used at CloudFront to serve static files from S3 bucket
####################

resource "aws_cloudfront_origin_access_control" "remittance_cloudfront_oacs" {
  name                              = "${module.remittance_static_assets_s3.bucket_id}-s3-${local.aws_region}-aws"
  description                       = "OAC for Static assets bucket to be used at remittance Cloud Front Origin"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

module "pci_cloudfront_remittance" {
  source                               = "app.terraform.io/nrg-digital/cloudfront-multi-origins/aws"
  version                              = "0.0.33"
  aliases                              = [local.remittance_domain_name]
  comment                              = "CloudFront distribution for PCI Remittance Application - stage"
  waf_acl_arn                          = module.remittance_cloudfront_waf.waf_acl_arn
  ops_bucket_domain_name               = module.digital_ops_assets_s3.bucket_regional_domain_name
  ops_bucket_config_folder             = local.s3_remittance_ops_config_folder_stage
  cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.pci_cf_default_cache_policy.id
  cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.pci_cf_default_cache_policy.id
  cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.pci_cf_default_cache_policy.id
  lae_maintenance_and_redirects_fn_arn = aws_lambda_function.pci_stage_lae_maintenance_and_redirects_function.qualified_arn
  lae_index_rewrite_fn_arn             = aws_lambda_function.pci_stage_lae_index_rewrite_function.qualified_arn
  lae_add_security_headers_fn_arn      = aws_lambda_function.pci_stage_lae_add_security_headers_function.qualified_arn
  logging_bucket_domain_name           = module.digital_logs_s3.bucket_domain_name
  logs_prefix                          = "pci-remittance-cloudfront"
  s3_origin_access_control_id          = aws_cloudfront_origin_access_control.remittance_cloudfront_oacs.id
  rest_api_gateways_with_contextpath = {
    "rest_api_gw_1" = {
      api_gw_name  = "pci-remittance-rest"
      context_path = ["/api/remittance","/api/remittance/*"]
      lambda_function_association = {
        viewer-request = {
          event_type   = "viewer-request"
          lambda_arn   = aws_lambda_function.pci_stage_lae_maintenance_and_redirects_function.qualified_arn
          include_body = false
        }
        origin-response = {
          event_type   = "origin-response"
          lambda_arn   = aws_lambda_function.pci_stage_lae_add_security_headers_function.qualified_arn
          include_body = false
        }
      }
      origin_request_policy_id            = data.aws_cloudfront_origin_request_policy.all_viewer_except_host_header.id
      cache_policy_id                    = data.aws_cloudfront_cache_policy.caching_disabled.id
    }
  }
  http_api_gateways_with_contextpath = {
    "http_api_gw_1" = {
      api_gw_name  = "pci-http-remittance"
      context_path = ["/protected/remittance","/protected/remittance/*"]
      lambda_function_association = {
        viewer-request = {
          event_type   = "viewer-request"
          lambda_arn   = aws_lambda_function.pci_stage_lae_maintenance_and_redirects_function.qualified_arn
          include_body = false
        }
        origin-response = {
          event_type   = "origin-response"
          lambda_arn   = aws_lambda_function.pci_stage_lae_add_security_headers_function.qualified_arn
          include_body = false
        }
      }
      origin_request_policy_id            = data.aws_cloudfront_origin_request_policy.all_viewer_except_host_header.id
      cache_policy_id                    = data.aws_cloudfront_cache_policy.caching_disabled.id
    }
  }
  s3_buckets_with_contextpath = {
    "app_bucket" = {
      bucket_name = "ccr-pci-remittance-app-bucket"
      context_path = ["static/remittance","/static/remittance/*"]
      custom_dir_path  = "static/remittance"
      lambda_function_association = {
        viewer-request = {
          event_type   = "viewer-request"
          lambda_arn   = aws_lambda_function.pci_stage_lae_maintenance_and_redirects_function.qualified_arn
          include_body = false
        }
        origin-response = {
          event_type   = "origin-response"
          lambda_arn   = aws_lambda_function.pci_stage_lae_add_security_headers_function.qualified_arn
          include_body = false
        }
      }
      origin_request_policy_id           = data.aws_cloudfront_origin_request_policy.cors_s3_origin.id
      cache_policy_id                    = aws_cloudfront_cache_policy.pci_cf_default_cache_policy.id
    }
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-pci-remittance-cloudfront"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-pci-remittance-cloudfront"
  })
  #site_domain_name = local.remittance_domain_name
  private_zone_id  = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_stage.outputs.nrg_ccr_stage_private_zone_id
  default_root     = local.website_config_index_suffix
  zone_prefix      = local.zone_prefix
  root_domain      = local.root_domain
}