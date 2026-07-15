module "nrg_aem_reliant_prelive_content_cloudfront" {
  source = "terraform-aws-modules/cloudfront/aws"
  version = "5.0.1"
  aliases             = ["prelive-content.reliant.com"]
  comment             = "CloudFront distribution for NRG AEM Reliant prelive-content Site"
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
    query_string    = false
    min_ttl         = 60
    default_ttl     = 60
    max_ttl         = 60

    use_forwarded_values = true
    headers              = ["Host", "Authorization"]
    cookies_forward      = "whitelist"
    cookies_whitelisted_names = ["langCodeCookie", "DL_DEST", "DL_SRC", "ReliantLoginState_shared", "lastSectionVisited_shared", "tdspCookie_shared"]
    

    lambda_function_association = {

      # Valid keys: viewer-request, origin-request, viewer-response, origin-response
      viewer-request = {
        lambda_arn   = aws_lambda_function.prelive_reliant_lae_maintenance_and_redirects_function.qualified_arn
        include_body = false
      }
      origin-response = {
        lambda_arn = aws_lambda_function.prelive_reliant_lae_add_security_headers_function.qualified_arn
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
        lambda_arn   = aws_lambda_function.prelive_reliant_lae_handle_search_engine_robots_function.qualified_arn
        include_body = false
      }
    }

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
        lambda_arn   = aws_lambda_function.prelive_reliant_lae_serve_favicon_function.qualified_arn
        include_body = false
      }
    }

  }
  ]


  logging_config = {
    bucket = aws_s3_bucket.nrg_prod_aem_logs.bucket_domain_name
    prefix = "cloudfront"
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
  }

  viewer_certificate = {
   # acm_certificate_arn      = aws_acm_certificate.nrg_prod_aem_premium_reliant_prelive_content_cert.arn
    acm_certificate_arn      = aws_acm_certificate_validation.prelive_certs["prelive_content_reliant"].certificate_arn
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
      Name           = "${local.common_name_prefix}-reliant-prelive-content-cloudfront"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-reliant-prelive-content-cloudfront"
    }
  )
}
