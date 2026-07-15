module "nrg_aem_de_canada_prelive_www_cloudfront" {
  source = "terraform-aws-modules/cloudfront/aws"
  version = "5.0.1"
  aliases             = ["prelive-www.directenergy.ca"]
  comment             = "CloudFront distribution for NRG AEM DE Canada Prelive www Sites"
  default_root_object = "index.html"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  web_acl_id          = module.nrg_aem_www_sites_cloudfront.waf_acl_arn

  default_cache_behavior = {
    target_origin_id       = "aem_prelive_www_alb"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD", "OPTIONS", "PUT", "PATCH", "POST", "DELETE"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    query_string    = true
    min_ttl         = 60
    default_ttl     = 60
    max_ttl         = 60

    use_forwarded_values = true
    headers              = ["Host"]
    cookies_forward      = "none"
    query_string_cache_keys = ["p","txtPromocode"]
    lambda_function_association = {

      # Valid keys: viewer-request, origin-request, viewer-response, origin-response
      viewer-request = {
        lambda_arn   = aws_lambda_function.prelive_de_canada_lae_maintenance_and_redirects_function.qualified_arn
        include_body = false
      }
      origin-response = {
        lambda_arn = aws_lambda_function.prelive_de_canada_lae_add_security_headers_function.qualified_arn
      }
    }

  }

  ordered_cache_behavior = [{
    path_pattern           = "/robots.txt"
    target_origin_id       = "aem_prelive_www_alb"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD", "OPTIONS"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    query_string    = false
    min_ttl         = 1800
    default_ttl     = 1800
    max_ttl         = 1800

    use_forwarded_values = true
    headers              = ["Host"]
    cookies_forward      = "none"

    lambda_function_association = {

      # Valid keys: viewer-request, origin-request, viewer-response, origin-response
      viewer-request = {
        lambda_arn   = aws_lambda_function.prelive_de_canada_lae_handle_search_engine_robots_function.qualified_arn
        include_body = false
      }
    }

    },
    {
    path_pattern           = "/googlee07f4e93d63e2fa5.html"
    target_origin_id       = "de_canada_s3_ops_assets_prelive"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    use_forwarded_values = false
    cache_policy_id = "${aws_cloudfront_cache_policy.de-canada-cf-s3-origin-cache-policy.id}"
    },
    {
      path_pattern           = "/favicon.ico"
      target_origin_id       = "aem_prelive_www_alb"
      viewer_protocol_policy = "redirect-to-https"

      allowed_methods = ["GET", "HEAD", "OPTIONS"]
      cached_methods  = ["GET", "HEAD"]
      compress        = true
      query_string    = false
      min_ttl         = 1800
      default_ttl     = 1800
      max_ttl         = 1800

      use_forwarded_values = true
      headers              = ["Host"]
      cookies_forward      = "none"

      lambda_function_association = {

        # Valid keys: viewer-request, origin-request, viewer-response, origin-response
        viewer-request = {
          lambda_arn   = aws_lambda_function.prelive_de_canada_lae_serve_favicon_function.qualified_arn
          include_body = false
        }
      }

    }
  ]

  logging_config = {
    bucket = aws_s3_bucket.nrg_prod_aem_logs.bucket_domain_name
    prefix = "cloudfront/de_canada_prelive"
  }

  origin = {
    aem_prelive_www_alb = {
      origin_id   = "aem_prelive_www_alb"
      domain_name = aws_alb.nrg_prod_prelive_www_dispatcher_lb.dns_name
      custom_header = [{
        name  = jsondecode(local.nrg_aem_pb_custom_header_kv).headername
        value = jsondecode(local.nrg_aem_pb_custom_header_kv).headervalue
      }]
      custom_origin_config = {
        http_port              = 80
        https_port             = 443
        origin_protocol_policy = "https-only"
        origin_ssl_protocols   = ["TLSv1.2"]
      }
    }
   de_canada_s3_ops_assets_prelive = {
      origin_id = "de_canada_s3_ops_assets_prelive"
      origin_access_control_id = aws_cloudfront_origin_access_control.pb_www_cf_oac.id
      domain_name = aws_s3_bucket.nrg_prod_digital_ops_assets.bucket_regional_domain_name
      origin_path = "/${local.s3_de_canada_ops_config_folder_prelive}"
    } 
  }

  viewer_certificate = {
    #acm_certificate_arn      = aws_acm_certificate.nrg_prod_aem_premium_de_canada_prelive_www_cert.arn
    acm_certificate_arn      = aws_acm_certificate_validation.prelive_certs["prelive_www_directenergy_ca"].certificate_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }
  custom_error_response = [{
    error_code         = 404
    response_code      = 404
    response_page_path = "/en/page-not-found"
    }
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-canada-prelive-www-cloudfront"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-canada-prelive-www-cloudfront"
    }
  )
}
