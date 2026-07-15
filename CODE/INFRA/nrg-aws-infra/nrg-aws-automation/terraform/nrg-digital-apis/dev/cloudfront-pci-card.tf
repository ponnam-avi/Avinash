
module "pci_cloudfront_card" {
  source                               = "app.terraform.io/nrg-digital/cloudfront-multi-origins/aws"
  version                              = "0.0.40"
  aliases                              = [local.pci_card_domain_name]
  comment                              = "CloudFront distribution for PCI Card"
  waf_acl_arn                          = module.paybank_cloudfront_waf.waf_acl_arn
  ops_bucket_domain_name               = module.digital_ops_assets_s3.bucket_regional_domain_name
  ops_bucket_config_folder             = local.s3_pci_card_ops_config_folder_dev
  cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.pci_cf_default_cache_policy.id
  cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.pci_cf_default_cache_policy.id
  cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.pci_cf_default_cache_policy.id
  lae_maintenance_and_redirects_fn_arn = aws_lambda_function.pci_card_dev_lae_maintenance_and_redirects_function.qualified_arn
  lae_index_rewrite_fn_arn             = aws_lambda_function.pci_dev_lae_index_rewrite_function.qualified_arn
  lae_add_security_headers_fn_arn      = aws_lambda_function.pci_dev_lae_add_security_headers_function.qualified_arn
  logging_bucket_domain_name           = module.digital_logs_s3.bucket_domain_name
  logs_prefix                          = "${local.app_display_name}-pci-card-cloudfront"
  s3_origin_access_control_id          = aws_cloudfront_origin_access_control.paybank_cloudfront_oacs.id
  custom_error_response = [{
    error_code            = "403"
    response_code         = "403"
    response_page_path    = "/protected/cc"
  }]
  rest_api_gateways_with_contextpath = {
    "rest_api_gw_1" = {
      api_gw_name  = "pci-rest-card"
      context_path = ["/api/token*"]
      lambda_function_association = {
        viewer-request = {
          event_type   = "viewer-request"
          lambda_arn   = aws_lambda_function.pci_card_dev_lae_maintenance_and_redirects_function.qualified_arn
          include_body = false
        }
        origin-response = {
          event_type   = "origin-response"
          lambda_arn   = aws_lambda_function.pci_dev_lae_add_security_headers_function.qualified_arn
          include_body = false
        }
      }
      origin_request_policy_id            = data.aws_cloudfront_origin_request_policy.all_viewer_except_host_header.id
      cache_policy_id                    = data.aws_cloudfront_cache_policy.caching_disabled.id
    }
  }
  http_api_gateways_with_contextpath = {
    "http_api_gw_1" = {
      api_gw_name  = "pci-http-card"
      context_path = ["/protected/cc","/protected/cc/*"]
      lambda_function_association = {
        viewer-request = {
          event_type   = "viewer-request"
          lambda_arn   = aws_lambda_function.pci_card_dev_lae_maintenance_and_redirects_function.qualified_arn
          include_body = false
        }
        origin-response = {
          event_type   = "origin-response"
          lambda_arn   = aws_lambda_function.pci_dev_lae_add_security_headers_function.qualified_arn
          include_body = false
        }
      }
      origin_request_policy_id            = data.aws_cloudfront_origin_request_policy.all_viewer_except_host_header.id
      cache_policy_id                    = data.aws_cloudfront_cache_policy.caching_disabled.id
    }
  }
  s3_buckets_with_contextpath = {
    "app_bucket" = {
      bucket_name = "pci-card-app-bucket"
      context_path = ["/static/cc/*"]
      custom_dir_path  = "static/cc"
      lambda_function_association = {
        viewer-request = {
          event_type   = "viewer-request"
          lambda_arn   = aws_lambda_function.pci_card_dev_lae_maintenance_and_redirects_function.qualified_arn
          include_body = false
        }
        origin-response = {
          event_type   = "origin-response"
          lambda_arn   = aws_lambda_function.pci_dev_lae_add_security_headers_function.qualified_arn
          include_body = false
        }
      }
      origin_request_policy_id            = data.aws_cloudfront_origin_request_policy.all_viewer_except_host_header.id
      cache_policy_id                    = aws_cloudfront_cache_policy.cf_cache_policy.id
    }
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.app_display_name}"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}"
  })
 # site_domain_name = local.pci_card_domain_name
  private_zone_id  = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_dev_private_zone_id
  default_root     = ""
  zone_prefix      = local.zone_prefix
  root_domain      = local.root_domain
}

resource "aws_s3_bucket_policy" "s3_card_app_bucket_policy" {
  bucket = module.pci_cloudfront_card.s3_bucket_ids["app_bucket"]
  policy = data.aws_iam_policy_document.nrg_card_app_bucket_policy_doc.json
}