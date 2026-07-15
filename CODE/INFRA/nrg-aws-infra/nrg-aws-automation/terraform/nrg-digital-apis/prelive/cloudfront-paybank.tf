####################
# Invoke Module to create WAF for CloudFront Distribution
####################
module "paybank_cloudfront_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-paybank-cloudfront"
  common_tags        = local.common_tags
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.waf_nrg_ip_list
  )
}


module "paybank_cloudfront" {
  source                               = "app.terraform.io/nrg-digital/digital-static-assets-cloudfront/aws"
  aliases                              = [local.paybank_domain_name]
  comment                              = "CloudFront distribution for paybank"
  waf_acl_arn                          = module.paybank_cloudfront_waf.waf_acl_arn
  app_bucket_origin_access_control_id  = aws_cloudfront_origin_access_control.paybank_cloudfront_oacs.id
  app_bucket_domain_name               = module.paybank_static_assets_s3.bucket_regional_domain_name
  ops_bucket_origin_access_control_id  = aws_cloudfront_origin_access_control.ops_cf_oac.id
  ops_bucket_domain_name               = module.digital_ops_assets_s3.bucket_regional_domain_name
  ops_bucket_config_folder             = local.s3_paybank_ops_config_folder_prelive
  cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.cf_cache_policy.id
  cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.cf_cache_policy.id
  cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.cf_cache_policy.id
  lae_maintenance_and_redirects_fn_arn = aws_lambda_function.paybank_prelive_lae_maintenance_and_redirects_function.qualified_arn
  lae_index_rewrite_fn_arn             = aws_lambda_function.paybank_prelive_lae_index_rewrite_function.qualified_arn
  lae_add_security_headers_fn_arn      = aws_lambda_function.paybank_prelive_lae_add_security_headers_function.qualified_arn
  logging_bucket_domain_name           = module.digital_logs_s3.bucket_domain_name
  logs_prefix                          = "${local.app_display_name}-cloudfront"
  custom_error_response = [{
    error_caching_min_ttl = "10"
    error_code            = "404"
    response_code         = "404"
    response_page_path    = "/index.html"
  }]
  cloudfront_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.app_display_name}-cloudfront"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}-cloudfront"
  })
  site_domain_name = local.paybank_domain_name
  certificate_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.app_display_name}-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}-cert"
  })
  private_zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_prelive_private_zone_id
  default_root    = local.website_config_index_suffix 
}

####################
# Cache policy to be used with CloudFront for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "cf_cache_policy" {
  name        = "${local.common_name_prefix}-paybank-cf-cache-policy"
  comment     = "paybank CloudFront cache policy"
  default_ttl = 1800
  max_ttl     = 1800
  min_ttl     = 1800
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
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

resource "aws_cloudfront_origin_access_control" "paybank_cloudfront_oacs" {
  name                              = "${module.paybank_static_assets_s3.bucket_id}-s3-${local.aws_region}-amznws"
  description                       = "OAC for Static assets bucket to be used at paybank Cloud Front Origin"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

####################
# Origin Access Control to be used at CloudFront to serve OPS files from S3 bucket. 
####################
resource "aws_cloudfront_origin_access_control" "ops_cf_oac" {
  name                              = "${module.digital_ops_assets_s3.bucket_id}-s3-${local.aws_region}-amznws"
  description                       = "OAC for Digital Ops assets bucket to be used at ${local.app_display_name} Cloudfront"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}
