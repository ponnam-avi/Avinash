
module "pci_cloudfront_remittance_bank" {
  source                               = "app.terraform.io/nrg-digital/cloudfront-multi-origins/aws"
  version                              = "0.0.33"
  aliases                              = [local.remittance_bank_domain_name]
  comment                              = "CloudFront distribution for PCI Remittance Bank Application - Stage"
  waf_acl_arn                          = module.remittance_cloudfront_waf.waf_acl_arn
  ops_bucket_domain_name               = module.digital_ops_assets_s3.bucket_regional_domain_name
  ops_bucket_config_folder             = local.s3_remittance_bank_ops_config_folder_stage
  cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.pci_cf_default_cache_policy.id
  cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.pci_cf_default_cache_policy.id
  cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.pci_cf_default_cache_policy.id
  lae_maintenance_and_redirects_fn_arn = aws_lambda_function.pci_stage_lae_maintenance_and_redirects_function.qualified_arn
  lae_index_rewrite_fn_arn             = aws_lambda_function.pci_stage_lae_index_rewrite_function.qualified_arn
  lae_add_security_headers_fn_arn      = aws_lambda_function.pci_stage_lae_add_security_headers_function.qualified_arn
  logging_bucket_domain_name           = module.digital_logs_s3.bucket_domain_name
  logs_prefix                          = "pci-remittance-cloudfront-bank"
  s3_origin_access_control_id          = aws_cloudfront_origin_access_control.remittance_cloudfront_oacs.id
  rest_api_gateways_with_contextpath = {
    "rest_api_gw_1" = {
      api_gw_name  = "pci-remittance-rest-bank"
      context_path = ["/api/bank/generate*"]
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
      origin_request_policy_id           = data.aws_cloudfront_origin_request_policy.all_viewer_except_host_header.id
      cache_policy_id                    = data.aws_cloudfront_cache_policy.caching_disabled.id
    }
   }
    
  http_api_gateways_with_contextpath = {
    "http_api_gw_1" = {
      api_gw_name  = "pci-http-remittance-bank"
      context_path = ["/protected/bank/remittance", "/protected/bank/remittance/*", "/protected/bank/api/*"]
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
      cache_policy_id                     = data.aws_cloudfront_cache_policy.caching_disabled.id
    }
  }
  s3_buckets_with_contextpath = {
    "app_bucket" = {
      bucket_name = "ccr-pci-remittance-bank-app-bucket"
      context_path = ["/static/bank/*"]
      custom_dir_path  = "static/bank"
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
      origin_request_policy_id            = data.aws_cloudfront_origin_request_policy.cors_s3_origin.id
      cache_policy_id                     = aws_cloudfront_cache_policy.pci_cf_default_cache_policy.id
    }
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-pci-remittance-bank-cloudfront"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-pci-remittance-bank-cloudfront"
  })
  #site_domain_name = local.remittance_bank_domain_name
  private_zone_id  = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_stage.outputs.nrg_ccr_stage_private_zone_id
  default_root     = local.website_config_index_suffix
  zone_prefix      = local.zone_prefix
  root_domain      = local.root_domain
}