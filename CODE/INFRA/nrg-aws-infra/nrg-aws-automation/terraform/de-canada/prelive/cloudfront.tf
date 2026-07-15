#####################
### shop Resources ####
#####################

####################
# Invoke Module to create WAF for CloudFront Distribution
####################
module "de_canada_prelive_shop_cloudfront_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-shop-cloudfront"
  common_tags        = local.common_tags
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list
  )
}


module "de_canada_prelive_shop_cloudfront" {
  source = "terraform-aws-modules/cloudfront/aws"
  version = "5.0.1"

  aliases             = [local.oe_site_domain_name]
  comment             = "CloudFront distribution for DE Canada shop"
  default_root_object = "index.html"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  web_acl_id          = module.de_canada_prelive_shop_cloudfront_waf.waf_acl_arn

  default_cache_behavior = {
    target_origin_id       = "s3_bucket_dep"
    viewer_protocol_policy = "allow-all"

    allowed_methods      = ["GET", "HEAD", "OPTIONS"]
    cached_methods       = ["GET", "HEAD"]
    compress             = true
    use_forwarded_values = false
    cache_policy_id      = "${aws_cloudfront_cache_policy.cf_cache_policy.id}"

    lambda_function_association = {

      # Valid keys: viewer-request, origin-request, viewer-response, origin-response
      viewer-request = {
        lambda_arn   = aws_lambda_function.de_canada_prelive_shop_lae_maintenance_and_redirects_function.qualified_arn
        include_body = false
      }
      origin-request = {
        lambda_arn   = aws_lambda_function.de_canada_prelive_shop_lae_index_rewrite_function.qualified_arn
        include_body = false
      }
      origin-response = {
        lambda_arn = aws_lambda_function.de_canada_prelive_shop_lae_add_security_headers_function.qualified_arn
      }
    }
  }
  ordered_cache_behavior = [{
    path_pattern           = "/robots.txt"
    target_origin_id       = "s3_bucket_dep"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods      = ["GET", "HEAD", "OPTIONS"]
    cached_methods       = ["GET", "HEAD"]
    compress             = true
    use_forwarded_values = false
    cache_policy_id      = "${aws_cloudfront_cache_policy.cf_cache_policy.id}"

    lambda_function_association = {

      # Valid keys: viewer-request, origin-request, viewer-response, origin-response
      viewer-request = {
        lambda_arn   = aws_lambda_function.de_canada_prelive_shop_lae_handle_search_engine_robots_function.qualified_arn
        include_body = false
      }
    }

    },
    {
      path_pattern           = "/favicon.ico"
      target_origin_id       = "s3_bucket_dep"
      viewer_protocol_policy = "redirect-to-https"

      allowed_methods      = ["GET", "HEAD", "OPTIONS"]
      cached_methods       = ["GET", "HEAD"]
      compress             = true
      use_forwarded_values = false
      cache_policy_id      = "${aws_cloudfront_cache_policy.cf_cache_policy.id}"

      lambda_function_association = {

        # Valid keys: viewer-request, origin-request, viewer-response, origin-response
        viewer-request = {
          lambda_arn   = aws_lambda_function.de_canada_prelive_shop_lae_serve_favicon_function.qualified_arn
          include_body = false
        }
      }
    },
    {
      path_pattern           = "/regulated/*"
      target_origin_id       = "s3_bucket_ders"
      viewer_protocol_policy = "redirect-to-https"

      allowed_methods      = ["GET", "HEAD", "OPTIONS"]
      cached_methods       = ["GET", "HEAD"]
      compress             = true
      use_forwarded_values = false
      cache_policy_id      = "${aws_cloudfront_cache_policy.cf_cache_policy.id}"

      lambda_function_association = {

        # Valid keys: viewer-request, origin-request, viewer-response, origin-response
        viewer-request = {
          lambda_arn   = aws_lambda_function.de_canada_prelive_shop_lae_maintenance_and_redirects_function.qualified_arn
          include_body = false
        }
        origin-request = {
          lambda_arn   = aws_lambda_function.de_canada_prelive_shop_lae_index_rewrite_function.qualified_arn
          include_body = false
        }
        origin-response = {
          lambda_arn = aws_lambda_function.de_canada_prelive_shop_lae_add_security_headers_function.qualified_arn
        }
      }
    }
  ]

  logging_config = {
    bucket = aws_s3_bucket.de_canada_prelive_logs.bucket_domain_name
    prefix = "shop-cloudfront"
  }

  origin = {
    s3_bucket_dep = {
      origin_id                = "s3_bucket_dep"
      origin_access_control_id = aws_cloudfront_origin_access_control.cf_shop_oac.id
      domain_name              = aws_s3_bucket.de_canada_prelive_shop_dep_static_assets.bucket_regional_domain_name
    }
    s3_bucket_ders = {
      origin_id                = "s3_bucket_ders"
      origin_access_control_id = aws_cloudfront_origin_access_control.cf_shop_oac.id
      domain_name              = aws_s3_bucket.de_canada_prelive_shop_ders_static_assets.bucket_regional_domain_name
    }
  }

  custom_error_response = [{
    error_caching_min_ttl = "10"
    error_code            = "404"
    response_code         = "200"
    response_page_path    = "/index.html"
  }]

  viewer_certificate = {
    acm_certificate_arn      = aws_acm_certificate_validation.de_canada_prelive_shop_www_cert.certificate_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-shop-cloudfront"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-shop-cloudfront"
    }
  )

}

####################
# Create AWS Certificate Manager for DE Canada shop prelive
####################
resource "aws_acm_certificate" "de_canada_prelive_shop_www_cert" {
  domain_name       = local.oe_site_domain_name
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-shop-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-shop-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for DE Canada shop prelive
####################
resource "aws_acm_certificate_validation" "de_canada_prelive_shop_www_cert" {
  certificate_arn = aws_acm_certificate.de_canada_prelive_shop_www_cert.arn

  timeouts {
    create = "5m"
  }
}

####################
# Create AWS Route 53 Zone Record for DE Canada shop prelive Cloudfront
####################
resource "aws_route53_record" "de_canada_prelive_shop_cloudfront" {
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.de_canada_prelive_private_zone_id
  name            = local.oe_site_domain_name
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = module.de_canada_prelive_shop_cloudfront.cloudfront_distribution_domain_name
    zone_id                = module.de_canada_prelive_shop_cloudfront.cloudfront_distribution_hosted_zone_id
    evaluate_target_health = false
  }
}

#####################
### Account Resources ####
#####################

####################
# Invoke Module to create WAF for CloudFront Distribution
####################
module "de_canada_prelive_account_cloudfront_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-account-cloudfront"
  common_tags        = local.common_tags
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list
  )
}

module "de_canada_account_prelive_cloudfront" {
  source = "terraform-aws-modules/cloudfront/aws"
  version = "5.0.1"

  aliases             = [local.oam_site_domain_name]
  comment             = "CloudFront distribution for DE Canada account"
  default_root_object = "index.html"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  web_acl_id          = module.de_canada_prelive_account_cloudfront_waf.waf_acl_arn

  create_origin_access_identity = true
  origin_access_identities = {
    s3_bucket_identity = "${local.common_name_prefix}-origin-access-identity"
  }

  default_cache_behavior = {
    target_origin_id       = "s3_bucket"
    viewer_protocol_policy = "allow-all"

    allowed_methods = ["GET", "HEAD", "OPTIONS"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    query_string    = true

    parameters_in_cache_key_and_forwarded_to_origin = {
      headers_config = {
        header_behavior = "whitelist"
        headers = {
          items = ["CloudFront-Viewer-Country", "CloudFront-Viewer-Country-Name", "CloudFront-Viewer-City", "CloudFront-Viewer-Postal-Code"]
        }
      }
    }
    lambda_function_association = {

      # Valid keys: viewer-request, origin-request, viewer-response, origin-response
      viewer-request = {
        lambda_arn   = aws_lambda_function.de_canada_prelive_account_lae_maintenance_and_redirects_function.qualified_arn
        include_body = false
      }

      origin-response = {
        lambda_arn = aws_lambda_function.de_canada_prelive_account_lae_add_security_headers_function.qualified_arn
      }
    }
  }
  ordered_cache_behavior = [{
    path_pattern           = "/robots.txt"
    target_origin_id       = "s3_bucket"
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
        lambda_arn   = aws_lambda_function.de_canada_prelive_account_lae_handle_search_engine_robots_function.qualified_arn
        include_body = false
      }
    }

    },
    {
      path_pattern           = "/favicon.ico"
      target_origin_id       = "s3_bucket"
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
          lambda_arn   = aws_lambda_function.de_canada_prelive_account_lae_serve_favicon_function.qualified_arn
          include_body = false
        }
      }

  }]

  logging_config = {
    bucket = aws_s3_bucket.de_canada_prelive_logs.bucket_domain_name
    prefix = "account-cloudfront"
  }

  origin = {
    s3_bucket = {
      domain_name = aws_s3_bucket.de_canada_prelive_account_static_assets.bucket_regional_domain_name
      s3_origin_config = {
        origin_access_identity = "s3_bucket_identity"
      }
    }
  }

  custom_error_response = [{
    error_caching_min_ttl = "10"
    error_code            = "404"
    response_code         = "200"
    response_page_path    = "/index.html"
  }]

  viewer_certificate = {
    acm_certificate_arn = aws_acm_certificate_validation.de_canada_prelive_account_www_cert.certificate_arn
    ssl_support_method  = "sni-only"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-account-cloudfront"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-account-cloudfront"
    }
  )

}

####################
# Create AWS Certificate Manager for DE Canada account prelive
####################
resource "aws_acm_certificate" "de_canada_prelive_account_www_cert" {
  domain_name       = local.oam_site_domain_name
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-account-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-account-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for DE Canada account prelive
####################
resource "aws_acm_certificate_validation" "de_canada_prelive_account_www_cert" {
  certificate_arn = aws_acm_certificate.de_canada_prelive_account_www_cert.arn

  timeouts {
    create = "5m"
  }
}

####################
# Create AWS Route 53 Zone Record for DE Canada account prelive Cloudfront
####################
resource "aws_route53_record" "de_canada_prelive_account_cloudfront" {
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.de_canada_prelive_private_zone_id
  name            = local.oam_site_domain_name
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = module.de_canada_account_prelive_cloudfront.cloudfront_distribution_domain_name
    zone_id                = module.de_canada_account_prelive_cloudfront.cloudfront_distribution_hosted_zone_id
    evaluate_target_health = false
  }
}
####################
# Origin Access Control to be used at CloudFront to serve static files from S3 bucket. 
####################
resource "aws_cloudfront_origin_access_control" "cf_shop_oac" {
  name                              = "nrg-custom-cloudfront-oac"
  description                       = "OAC for Static assets bucket to be used at Shop Cloud Front Origin"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

####################
# Cache policy to be used with CloudFront for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "cf_cache_policy" {
  name        = "${local.common_name_prefix}-de-ca-cf-cache-policy"
  comment     = "DE CA CloudFront cache policy"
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