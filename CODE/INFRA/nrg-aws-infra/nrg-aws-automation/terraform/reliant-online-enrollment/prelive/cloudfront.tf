module "nrg_reliant_oe_cloudfront" {
  source = "terraform-aws-modules/cloudfront/aws"
  version = "5.0.1"
  aliases             = [local.external_sites.signup.domain_name]
  comment             = "CloudFront distribution for Reliant Signup Prelive"
  default_root_object = "index.html"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  #web_acl_id          = module.reliant_oe_waf_cloudfront.waf_acl_arn
  web_acl_id          = data.terraform_remote_state.reliant_prelive_workspace.outputs.digital_cloudfront_wafv2_acl_arn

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
      origin-request = {
        lambda_arn   = aws_lambda_function.reliant_oe_prelive_lae_index_rewrite_function.qualified_arn
        include_body = false        
      }

      viewer-request = {
        lambda_arn   = aws_lambda_function.prelive_oe_reliant_lae_maintenance_and_redirects_function.qualified_arn
        include_body = false
      }

      origin-response = {
        lambda_arn = aws_lambda_function.prelive_oe_reliant_lae_add_security_headers_function.qualified_arn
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
        lambda_arn   = aws_lambda_function.prelive_oe_reliant_lae_handle_search_engine_robots_function.qualified_arn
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
        lambda_arn   = aws_lambda_function.prelive_oe_reliant_lae_serve_favicon_function.qualified_arn
        include_body = false
      }
    }

  }]

  logging_config = {
    bucket = aws_s3_bucket.reliant_prelive_oe_logs.bucket_domain_name
    prefix = "cloudfront/"
  }

  origin = {
    s3_bucket = {
      domain_name = aws_s3_bucket.reliant_prelive_static_assets.bucket_regional_domain_name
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
    }
  ]

  viewer_certificate = {
    acm_certificate_arn = aws_acm_certificate.prelive_signup_reliant_com_cert.arn
    ssl_support_method  = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-cloudfront"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-cloudfront"
    }
  )

}

####################
# Create AWS Route 53 Zone Record for Cloudfront
####################
resource "aws_route53_record" "nrg_reliant_oe_cloudfront" {
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_prelive.outputs.reliant_prelive_private_zone_id
  name            = local.oe_cf_site_domain_name
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = module.nrg_reliant_oe_cloudfront.cloudfront_distribution_domain_name
    zone_id                = module.nrg_reliant_oe_cloudfront.cloudfront_distribution_hosted_zone_id
    evaluate_target_health = false
  }
}

####################
# Create AWS Certificate Manager for Reliant OE WWW Site
####################
resource "aws_acm_certificate" "reliant_oe_prelive_cf_www_cert" {
  domain_name       = local.oe_cf_site_domain_name
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-reliant-oe-cf-www-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-reliant-oe-cf-www-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for Reliant OE WWW Site
####################
resource "aws_acm_certificate_validation" "reliant_oe_prelive_cf_www_cert_arn" {
  certificate_arn = aws_acm_certificate.reliant_oe_prelive_cf_www_cert.arn
}



module "nrg_shop_reliant_cloudfront" {
  source = "terraform-aws-modules/cloudfront/aws"
  version = "5.0.1"
  aliases             = [local.shop_site_domain_name]
  comment             = "CloudFront distributino for Reliant Shop Prelive"
  default_root_object = "index.html"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  web_acl_id          = module.reliant_oe_waf_cloudfront.waf_acl_arn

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
        lambda_arn   = aws_lambda_function.prelive_shop_reliant_lae_maintenance_and_redirects_function.qualified_arn
        include_body = false
      }

      origin-request = {
          lambda_arn   = aws_lambda_function.reliant_oe_prelive_lae_index_rewrite_function.qualified_arn
          include_body = false        
      }

      origin-response = {
        lambda_arn = aws_lambda_function.prelive_shop_reliant_lae_add_security_headers_function.qualified_arn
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
        lambda_arn   = aws_lambda_function.prelive_shop_reliant_lae_handle_search_engine_robots_function.qualified_arn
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
        lambda_arn   = aws_lambda_function.prelive_shop_reliant_lae_serve_favicon_function.qualified_arn
        include_body = false
      }
    }

  },
  { 
    path_pattern           = "/agent-login"
    target_origin_id       = "s3_bucket"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods      = ["HEAD", "DELETE", "POST", "GET", "OPTIONS", "PUT", "PATCH"]
    cached_methods       = ["HEAD", "GET"]
    compress             = true
    use_forwarded_values = false
    cache_policy_id      = data.aws_cloudfront_cache_policy.cf_managed_caching_disabled_cache_policy.id
      
    lambda_function_association = {

      # Valid keys: viewer-request, origin-request, viewer-response, origin-response
      viewer-request = {
       lambda_arn   = aws_lambda_function.lae_cf_post_handler_function.qualified_arn
       include_body = true
      }

    }

  }]


  logging_config = {
    bucket = aws_s3_bucket.reliant_prelive_oe_logs.bucket_domain_name
    prefix = "cloudfront/"
  }

  origin = {
    s3_bucket = {
      domain_name = aws_s3_bucket.shop_reliant_prelive_static_assets.bucket_regional_domain_name
      s3_origin_config = {
        origin_access_identity = "s3_bucket_identity"
      }
    }
  }

  custom_error_response = [
    {
      error_caching_min_ttl = "10"
      error_code            = "404"      
      response_code         = "404"
      response_page_path    = "/errorpages/404-page-en.html"
    }
  ]

  viewer_certificate = {
    acm_certificate_arn = aws_acm_certificate_validation.nrg_reliant_shop_prelive.certificate_arn
    ssl_support_method  = "sni-only"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-cloudfront"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-cloudfront"
    }
  )

}

####################
# Create AWS Certificate Manager for Shop Reliant Prelive
####################
resource "aws_acm_certificate" "nrg_reliant_shop_prelive" {
  domain_name       = "${local.project_shop}.${local.zone_prefix}.${local.domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for Shop Reliant Prelive
####################
resource "aws_acm_certificate_validation" "nrg_reliant_shop_prelive" {
  certificate_arn = aws_acm_certificate.nrg_reliant_shop_prelive.arn

  timeouts {
    create = "5m"
  }
}


####################
# Create AWS Route 53 Zone Record for Cloudfront
####################
resource "aws_route53_record" "nrg_reliant_shop_prelive_cloudfront" {
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_prelive.outputs.reliant_prelive_private_zone_id
  name            = local.shop_site_domain_name
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = module.nrg_shop_reliant_cloudfront.cloudfront_distribution_domain_name
    zone_id                = module.nrg_shop_reliant_cloudfront.cloudfront_distribution_hosted_zone_id
    evaluate_target_health = false
  }
}

####################
# AWS caching_disabled_cache_policy for Reliant 
####################
data "aws_cloudfront_cache_policy" "cf_managed_caching_disabled_cache_policy" {
  name = "Managed-CachingDisabled"
}