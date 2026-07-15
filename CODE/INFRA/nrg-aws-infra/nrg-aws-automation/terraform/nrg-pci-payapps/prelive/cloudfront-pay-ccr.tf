module "pay_ccr_cloudfront" {
  source                               = "app.terraform.io/nrg-digital/digital-static-assets-cloudfront/aws"
  aliases                              = [local.pay_ccr_domain_name]
  comment                              = "CloudFront distribution for pay-ccr"
  waf_acl_arn                          = module.cloudfront_waf.waf_acl_arn
  app_bucket_origin_access_control_id  = aws_cloudfront_origin_access_control.payapps_cloudfront_oacs.id
  app_bucket_domain_name               = module.paycc_internal_static_assets_s3.bucket_regional_domain_name
  ops_bucket_origin_access_control_id  = aws_cloudfront_origin_access_control.payapps_cloudfront_oacs.id
  ops_bucket_domain_name               = module.digital_ops_assets_s3.bucket_regional_domain_name
  ops_bucket_config_folder             = local.s3_pay_ccr_ops_config_folder_prelive
  cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.cf_cache_policy.id
  cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.cf_cache_policy.id
  cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.cf_cache_policy.id
  lae_maintenance_and_redirects_fn_arn = module.lae_maintenance_and_redirects["payccr"].qualified_arn
  lae_index_rewrite_fn_arn             = module.lae_index_rewrite["payccr"].qualified_arn
  lae_add_security_headers_fn_arn      = module.lae_add_security_headers["payccr"].qualified_arn
  logging_bucket_domain_name           = module.digital_logs_s3.bucket_domain_name
  logs_prefix                          = "${local.app_display_name}-pay-ccr-cloudfront"
  custom_error_response = [{
    error_caching_min_ttl = "10"
    error_code            = "404"
    response_code         = "404"
    response_page_path    = "/index.html"
  }]
  cloudfront_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.app_display_name}-pay-ccr-cloudfront"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}-pay-ccr-cloudfront"
  })
  site_domain_name = local.pay_ccr_domain_name
  certificate_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.app_display_name}-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}-cert"
  })
  private_zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_pci_prelive_private_zone_id
  default_root    = local.website_config_index_suffix
}