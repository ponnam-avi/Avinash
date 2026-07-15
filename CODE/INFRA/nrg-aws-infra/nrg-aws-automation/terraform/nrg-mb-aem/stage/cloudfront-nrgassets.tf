module "nrg_aem_nrgassets_cloudfront" {
  source = "terraform-aws-modules/cloudfront/aws"
  version = "5.0.1"
  aliases             = ["stg-assets-mb.nrg.com"]
  comment             = "CloudFront distribution for NRG AEM NRG Assets Site"
  default_root_object = "index.html"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  web_acl_id          = module.nrg_aem_www_sites_cloudfront.waf_acl_arn

  default_cache_behavior = {
    target_origin_id       = "aem_nrgassets_alb"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD", "OPTIONS", "PUT", "PATCH", "POST", "DELETE"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    use_forwarded_values = false
    cache_policy_id = "${aws_cloudfront_cache_policy.nrgassets-cf-aem-alb-origin-cache-policy.id}"

    lambda_function_association = {

      # Valid keys: viewer-request, origin-request, viewer-response, origin-response
      viewer-request = {
        lambda_arn   = aws_lambda_function.nrgassets_lae_maintenance_and_redirects_fn.qualified_arn
        include_body = false
      }
      origin-response = {
        lambda_arn = aws_lambda_function.nrgassets_lae_add_security_headers_function.qualified_arn
      }
    }
  }

  ordered_cache_behavior = [{
    path_pattern           = "/robots.txt"
    target_origin_id       = "nrgassets_s3_ops_assets"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    use_forwarded_values = false
    cache_policy_id = "${aws_cloudfront_cache_policy.nrgassets-cf-s3-origin-cache-policy.id}"
  },
  {
    path_pattern           = "/favicon.ico"
    target_origin_id       = "nrgassets_s3_ops_assets"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD", "OPTIONS"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    use_forwarded_values = false
    cache_policy_id = "${aws_cloudfront_cache_policy.nrgassets-cf-s3-origin-cache-policy.id}"
  },
  {
    path_pattern           = "/docusign-success.html"
    target_origin_id       = "nrgassets_s3_ops_assets"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD", "OPTIONS"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    use_forwarded_values = false
    cache_policy_id = "${aws_cloudfront_cache_policy.nrgassets-cf-s3-origin-cache-policy.id}"
  }
  ]

  logging_config = {
    bucket = aws_s3_bucket.nrg_stage_aem_logs.bucket_domain_name
    prefix = "cloudfront"
  }

  origin = {
    aem_nrgassets_alb = {
      origin_id   = "aem_nrgassets_alb"
      domain_name = aws_alb.nrg_stage_www_dispatcher_lb.dns_name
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
    nrgassets_s3_ops_assets = {
      origin_id = "nrgassets_s3_ops_assets"
      origin_access_control_id = aws_cloudfront_origin_access_control.mb_www_cf_oac.id
      domain_name = aws_s3_bucket.nrg_stage_digital_ops_assets.bucket_regional_domain_name
      origin_path = "/${local.s3_nrgassets_ops_config_folder_stage}"
    }
  }

  viewer_certificate = {
  #  acm_certificate_arn      = aws_acm_certificate.nrg_aem_mb_nrgassets_cert.arn
    acm_certificate_arn      = aws_acm_certificate_validation.certs["stg_assets_mb_nrg"].certificate_arn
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
      Name           = "${local.common_name_prefix}-nrgassets-cloudfront"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrgassets-cloudfront"
    }
  )
}