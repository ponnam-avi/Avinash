####################
# CloudFront Distribution for Marketing Microsites
####################
module "marketing_microsites_cloudfront" {
  source              = "terraform-aws-modules/cloudfront/aws"

  aliases             = local.marketing_microsites_external_domains
  comment             = "CloudFront distribution for Marketing Microsites"
  default_root_object = "index.html"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  web_acl_id          = module.digital_cloudfront_wafv2_acl.waf_acl_arn

  origin = {
    marketing_microsites_alb = {
      origin_id     = "marketing_microsites_alb"
      domain_name   = aws_lb.digital_marketing_alb.dns_name
      custom_origin_config = {
        http_port              = 80
        https_port             = 443
        origin_protocol_policy = "https-only"
        origin_ssl_protocols   = ["TLSv1.2"]
      }
    }
  }

  default_cache_behavior = {
    target_origin_id       = "marketing_microsites_alb"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD", "OPTIONS", "PUT", "PATCH", "POST", "DELETE"]
    cached_methods         = ["GET", "HEAD", "OPTIONS"]
    compress               = true
    use_forwarded_values   = false


    cache_policy_id          = "${aws_cloudfront_cache_policy.marketing_microsites.id}"
    origin_request_policy_id = data.aws_cloudfront_origin_request_policy.all_viewer_and_cf_headers.id
    
     lambda_function_association = {

       # Valid keys: viewer-request, origin-request, viewer-response, origin-response
      viewer-request = {
        lambda_arn   = module.lae_maintenance_and_redirects["marketing"].qualified_arn
        include_body = false
      }
      origin-response = {
        lambda_arn = module.lae_add_security_headers["marketing"].qualified_arn
      }
    }
  }

  ordered_cache_behavior = [{
    path_pattern           = "/robots.txt"
    target_origin_id       = "marketing_microsites_alb"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods      = ["GET", "HEAD", "OPTIONS"]
    cached_methods       = ["GET", "HEAD"]
    compress             = true
    use_forwarded_values = false
    cache_policy_id      = "${aws_cloudfront_cache_policy.marketing_microsites.id}"
    lambda_function_association = {

      # Valid keys: viewer-request, origin-request, viewer-response, origin-response
      viewer-request = {
        lambda_arn   =  module.lae_search_engine_robots_function["marketing"].qualified_arn
      }
    }
    },
    {
      path_pattern           = "/favicon.ico"
      target_origin_id       = "marketing_microsites_alb"
      viewer_protocol_policy = "redirect-to-https"

      allowed_methods      = ["GET", "HEAD", "OPTIONS"]
      cached_methods       = ["GET", "HEAD"]
      compress             = true
      use_forwarded_values = false
      cache_policy_id      = "${aws_cloudfront_cache_policy.marketing_microsites.id}"
      lambda_function_association = {

        # Valid keys: viewer-request, origin-request, viewer-response, origin-response
        viewer-request = {
          lambda_arn   = module.lae_serve_favicon_function["marketing"].qualified_arn
        }
      }
    }
  ] 

  custom_error_response = [{
    error_caching_min_ttl = 10
    error_code            = 404
    response_code         = 200
    response_page_path    = "/index.html"
  }]

  logging_config = {
    bucket = module.digital_logs_s3.bucket_domain_name
    prefix = "cloudfront-marketing_microsites"
  }

  viewer_certificate = {
    acm_certificate_arn      = aws_acm_certificate.stg_leads_nrg_com_cert.arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

 # Disable default OAC ("s3") for this ALB origin
  origin_access_control = {}

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-marketing_microsites-cloudfront"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-marketing_microsites-cloudfront"
    }
  )
}

####################
# AWS caching_disabled_cache_policy for Marketing Microsites
####################
/* 
data "aws_cloudfront_cache_policy" "cf_managed_caching_disabled_cache_policy" {
  name = "Managed-CachingDisabled"
} */

####################
# Cache Policy for Marketing Microsites
####################
resource "aws_cloudfront_cache_policy" "marketing_microsites" {
  name    = "${local.common_name_prefix}-marketing_microsites-cache-policy"
  comment = "Cache policy for marketing_microsites"

  default_ttl = 1
  max_ttl     = 1
  min_ttl     = 1

  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip   = true

    cookies_config {
      cookie_behavior = "all"
    }
    headers_config {
      header_behavior = "whitelist"
      headers {
        items    = ["Host", "Authorization"]
      }
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

####################
# origin_request_policy for Marketing Microsites
####################

data "aws_cloudfront_origin_request_policy" "all_viewer_and_cf_headers" {
  name = "Managed-AllViewerAndCloudFrontHeaders-2022-06"
}