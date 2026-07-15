module "nrg_aem_microsites_prelive_www_cloudfront" {
  source = "terraform-aws-modules/cloudfront/aws"
version = "5.0.1"

  aliases             = ["prelive-www.reliantstormcenter.com", "prelive-brandguide.reliant.com", "prelive-brand.greenmountain.com", "prelive-blog.cirroenergy.com"]
  comment             = "CloudFront distribution for NRG AEM Microsites www Site"
  default_root_object = "index.html"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  web_acl_id          = module.nrg_aem_www_sites_cloudfront.waf_acl_arn
#
  default_cache_behavior = {
    target_origin_id       = "aem_prelive_www_alb"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD", "OPTIONS", "PUT", "PATCH", "POST", "DELETE"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    use_forwarded_values = false
    cache_policy_id = "${aws_cloudfront_cache_policy.microsites-cf-aem-alb-origin-cache-policy-prelive.id}"

    lambda_function_association = {

      # Valid keys: viewer-request, origin-request, viewer-response, origin-response 
      viewer-request = {
        lambda_arn   = aws_lambda_function.prelive_microsites_lae_maintenance_and_redirects_fn.qualified_arn
        include_body = false
      }
      origin-response = {
        lambda_arn = aws_lambda_function.prelive_microsites_lae_add_security_headers_function.qualified_arn
      }
    }
  }

  ordered_cache_behavior = [{
    path_pattern           = "/robots.txt"
    target_origin_id       = "microsites_s3_ops_assets"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    use_forwarded_values = false
    cache_policy_id = "${aws_cloudfront_cache_policy.microsites-cf-s3-origin-cache-policy.id}"
  },
  {
    path_pattern           = "/favicon.ico"
    target_origin_id       = "microsites_s3_ops_assets"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD", "OPTIONS"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    use_forwarded_values = false
    cache_policy_id = "${aws_cloudfront_cache_policy.microsites-cf-s3-origin-cache-policy.id}"
  }
  ]

  logging_config = {
    bucket = aws_s3_bucket.nrg_prod_aem_logs.bucket_domain_name
    prefix = "cloudfront"
  }

  origin = {
    aem_www_alb = {
      origin_id   = "aem_prelive_www_alb"
      domain_name = aws_alb.nrg_prod_prelive_www_dispatcher_lb.dns_name
      custom_header = [ {
        name  = jsondecode(local.nrg_aem_mb_custom_header_kv).headername
        value = jsondecode(local.nrg_aem_mb_custom_header_kv).headervalue
      } ]
      custom_origin_config = {
        http_port              = 80
        https_port             = 443
        origin_protocol_policy = "https-only"
        origin_ssl_protocols   = ["TLSv1.2"]
      }
    }
    microsites_s3_ops_assets = {
      origin_id = "microsites_s3_ops_assets"
      origin_access_control_id = aws_cloudfront_origin_access_control.mb_www_cf_oac.id
      domain_name = aws_s3_bucket.nrg_prod_digital_ops_assets.bucket_regional_domain_name
      origin_path = "/${local.s3_microsites_ops_config_folder_prelive}"
    }
  }

  viewer_certificate = {
   # acm_certificate_arn      = aws_acm_certificate.nrg_aem_mb_prelive_www_microsites_cert.arn
    acm_certificate_arn      = aws_acm_certificate_validation.prelive_certs["prelive_reliantstormcenter_bundle"].certificate_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  custom_error_response = [{
    error_code         = 404
    response_code      = 404
    response_page_path = "/en/error"
    }, 
    {
    error_code         = 503
    response_code      = 503
    response_page_path = "/maintenance.html"
    }
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-microsites-prelive-www-cloudfront"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-microsites-prelive-www-cloudfront"
    }
  )
}