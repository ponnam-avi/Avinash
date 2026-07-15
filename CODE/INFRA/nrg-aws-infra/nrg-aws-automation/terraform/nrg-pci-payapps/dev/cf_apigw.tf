# locals {
#   test_domain_name              = "${local.environment}-test.${local.zone_prefix}.${local.root_domain}"
#   s3_test_ops_config_folder_dev = "test/dev"
# }

# #dummy commit

# ####################
# # Invoke Module to create WAF for CloudFront Distribution
# ####################
# module "test_cloudfront_waf" {
#   source = "../../modules/waf"

#   common_name_prefix = "${local.common_name_prefix}-test-cloudfront"
#   common_tags        = local.common_tags
#   scope              = "CLOUDFRONT"
#   ip_address_version = "IPV4"
#   ip_addresses = concat(
#     data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.waf_nrg_ip_list
#   )
# }

# ####################
# # Origin Access Control to be used at CloudFront to serve static files from S3 bucket
# ####################

# resource "aws_cloudfront_origin_access_control" "test_cloudfront_oacs" {
#   name                              = "test-s3-${local.aws_region}-amznws"
#   description                       = "OAC for test Cloud Front Origin"
#   origin_access_control_origin_type = "s3"
#   signing_behavior                  = "always"
#   signing_protocol                  = "sigv4"
# }

# ####################
# # Create s3 Bucket for Paybank
# ####################
# module "test_digital_ops_assets_s3" {
#   source                          = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
#   bucket_id                       = "${local.ccoe_naming_standards.site}-s3-${local.environment}-test-digital-ops-assets"
#   versioning_configuration_status = "Enabled"
#   tags = merge(local.common_tags, {
#     Name           = "${local.common_name_prefix}-ops-assets"
#     OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ops-assets"
#   })
# }

# ####################
# # Cache policy to be used with CloudFront for S3 Origin
# ####################
# resource "aws_cloudfront_cache_policy" "test_cf_cache_policy" {
#   name        = "${local.common_name_prefix}-test-cf-cache-policy"
#   comment     = "test CloudFront cache policy"
#   default_ttl = 1800
#   max_ttl     = 1800
#   min_ttl     = 1800
#   parameters_in_cache_key_and_forwarded_to_origin {
#     enable_accept_encoding_brotli = true
#     enable_accept_encoding_gzip   = true
#     cookies_config {
#       cookie_behavior = "none"
#     }
#     headers_config {
#       header_behavior = "none"
#     }
#     query_strings_config {
#       query_string_behavior = "none"
#     }
#   }
# }

# module "test_cloudfront" {
#   #  source                               = "app.terraform.io/nrg-digital/digital-cloudfront-multi-origins/aws"
#   source                               = "./modules/cf_multi_origin"
#   aliases                              = [local.test_domain_name]
#   comment                              = "CloudFront distribution for testing"
#   waf_acl_arn                          = module.test_cloudfront_waf.waf_acl_arn
#   ops_bucket_domain_name               = module.test_digital_ops_assets_s3.bucket_regional_domain_name
#   ops_bucket_config_folder             = local.s3_test_ops_config_folder_dev
#   cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.test_cf_cache_policy.id
#   cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.test_cf_cache_policy.id
#   cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.test_cf_cache_policy.id
#   lae_maintenance_and_redirects_fn_arn = module.lae_maintenance_and_redirects["payccr"].qualified_arn
#   lae_index_rewrite_fn_arn             = module.lae_index_rewrite["payccr"].qualified_arn
#   lae_add_security_headers_fn_arn      = module.lae_add_security_headers["payccr"].qualified_arn
#   logging_bucket_domain_name           = module.digital_logs_s3.bucket_domain_name
#   logs_prefix                          = "${local.app_display_name}-test-cloudfront"
#   custom_error_response = [{
#     error_caching_min_ttl = "10"
#     error_code            = "404"
#     response_code         = "404"
#     response_page_path    = "/index.html"
#   }]
#   api_gateways_with_contextpath = {
#     "api_gw_1" = {
#       api_gw_name  = "test1"
#       context_path = "testapigw1/"
#     },
#     "api_gw_2" = {
#       api_gw_name  = "test2"
#       context_path = "testapigw2/"
#     }
#   }
#   s3_buckets_with_contextpath = {
#     "s3_1" = {
#       bucket_name  = "cf-multi-origin-bucket-test1"
#       context_path = "tests31/"
#     },
#     "s3_2" = {
#       bucket_name  = "cf-multi-origin-bucket-test2"
#       context_path = "tests32/"
#     }
#   }
#   tags = merge(local.common_tags, {
#     Name           = "${local.common_name_prefix}-${local.app_display_name}"
#     OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}"
#   })
#   site_domain_name = "test.${local.zone_prefix}.${local.root_domain}"
#   private_zone_id  = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_dev_private_zone_id
#   default_root     = local.website_config_index_suffix
#   zone_prefix      = local.zone_prefix
#   root_domain      = local.root_domain
# }