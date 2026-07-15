locals {
  # S3 Origins from modules
  s3_module_origins = {
    for key, mod in module.digital_app_buckets_s3 :
    key => {
      domain_name = mod.bucket_domain_name
      origin_id   = key
      s3_origin_config = {
        origin_access_identity = "s3_bucket_identity_${mod.bucket_id}"
      }
    }
  }

  # API Gateway Origins
  api_gateway_origins = {
    for key, v in var.api_gateways_with_contextpath :
    "${v.api_gw_name}-apigw" => {
      domain_name = module.digital_api_gateways[key].domain_name
      origin_id   = key
      custom_origin_config = {
        http_port              = 80
        https_port             = 443
        origin_protocol_policy = "https-only"
        origin_ssl_protocols   = ["TLSv1.2"]
      }
    }
  }

  # Static origin like ops_bucket
  static_origin = {
    ops_bucket = {
      origin_id                = "ops_bucket"
      domain_name              = var.ops_bucket_domain_name
      origin_path              = "/${var.ops_bucket_config_folder}"
    }
  }

  # ✅ Merge all origins into one map
  merged_origins = merge(
    local.static_origin,
    local.s3_module_origins,
    local.api_gateway_origins
  )

  api_gateway_behaviors = [
    for key, val in var.api_gateways_with_contextpath : {
      path_pattern           = val.context_path
      target_origin_id       = key
      viewer_protocol_policy = "redirect-to-https"

      allowed_methods = ["GET", "HEAD", "OPTIONS"]
      cached_methods  = ["GET", "HEAD"]

      forwarded_values = {
        query_string = true
        headers      = ["*"]
        cookies = {
          forward = "all"
        }
      }

      lambda_function_association = {

      # Valid keys: viewer-request, origin-request, viewer-response, origin-response
      viewer-request = {
        lambda_arn   = val.lae_maintenance_and_redirects_fn_arn != null ? val.lae_maintenance_and_redirects_fn_arn : var.lae_maintenance_and_redirects_fn_arn
        include_body = false
      }
      origin-request = {
        lambda_arn   = val.lae_index_rewrite_fn_arn != null ? val.lae_index_rewrite_fn_arn : var.lae_index_rewrite_fn_arn
        include_body = false
      }
      origin-response = {
        lambda_arn = val.lae_add_security_headers_fn_arn != null ? val.lae_add_security_headers_fn_arn : var.lae_add_security_headers_fn_arn
      }
    }
    }
  ]

  s3_bucket_behaviors = [
    for key, val in var.s3_buckets_with_contextpath : {
      path_pattern           = val.context_path
      target_origin_id       = key
      viewer_protocol_policy = "redirect-to-https"

      allowed_methods = ["GET", "HEAD"]
      cached_methods  = ["GET", "HEAD"]

      forwarded_values = {
        query_string = false
        cookies = {
          forward = "none"
        }
      }

      lambda_function_association = {

      # Valid keys: viewer-request, origin-request, viewer-response, origin-response
      viewer-request = {
        lambda_arn   = val.lae_maintenance_and_redirects_fn_arn != null ? val.lae_maintenance_and_redirects_fn_arn : var.lae_maintenance_and_redirects_fn_arn
        include_body = false
      }
      origin-request = {
        lambda_arn   = val.lae_index_rewrite_fn_arn != null ? val.lae_index_rewrite_fn_arn : var.lae_index_rewrite_fn_arn
        include_body = false
      }
      origin-response = {
        lambda_arn = val.lae_add_security_headers_fn_arn != null ? val.lae_add_security_headers_fn_arn : var.lae_add_security_headers_fn_arn
      }
    }
    
    }
  ]

  # Additional static behaviors
  static_behaviors = [
    {
      path_pattern           = "/robots.txt"
      target_origin_id       = "ops_bucket"
      viewer_protocol_policy = var.viewer_protocol_policy
      allowed_methods        = ["GET", "HEAD", "OPTIONS"]
      cached_methods         = ["GET", "HEAD"]
      compress               = true
      use_forwarded_values   = false
      cache_policy_id        = var.cf_s3_origin_robots_cache_policy_id == "" ? var.cf_s3_origin_default_cache_policy_id : var.cf_s3_origin_robots_cache_policy_id
    },
    {
      path_pattern           = "/favicon.ico"
      target_origin_id       = "ops_bucket"
      viewer_protocol_policy = var.viewer_protocol_policy
      allowed_methods        = ["GET", "HEAD", "OPTIONS"]
      cached_methods         = ["GET", "HEAD"]
      compress               = true
      use_forwarded_values   = false
      cache_policy_id        = var.cf_s3_origin_favicon_cache_policy_id == "" ? var.cf_s3_origin_default_cache_policy_id : var.cf_s3_origin_favicon_cache_policy_id
    }
  ]

  all_ordered_behaviors = concat(
    local.static_behaviors,
    local.api_gateway_behaviors,
    local.s3_bucket_behaviors
  )
}

module "digital_api_gateways" {
    source = "app.terraform.io/nrg-digital/digital-rest-api-gateway-regional/aws"

    for_each = var.api_gateways_with_contextpath
    api_gw_name = "${each.value.api_gw_name}-apigw"
    api_gw_tags = var.tags
    api_gw_domain_name = "${each.value.api_gw_name}.${var.zone_prefix}.${var.root_domain}"
    api_gw_domain_tags = var.tags
    zone_id = "${var.private_zone_id}"
    cert_domain_name = "${each.value.api_gw_name}.${var.zone_prefix}.${var.root_domain}"
    api_gw_cert_tags = var.tags
}

module "digital_app_buckets_s3" {
    source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"

    for_each = var.s3_buckets_with_contextpath
    bucket_id = "s3-${each.value.bucket_name}"
    versioning_configuration_status = "Enabled"
    tags =  var.tags
}

module "digital_multi_origin_cloudfront" {
  source = "terraform-aws-modules/cloudfront/aws"

  aliases             = var.aliases
  comment             = var.comment
  default_root_object = var.default_root
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = var.price_class
  retain_on_delete    = false
  wait_for_deployment = true
  web_acl_id          = var.waf_acl_arn

  origin = local.merged_origins

  default_cache_behavior = {
    target_origin_id       = "app_bucket"
    viewer_protocol_policy = var.viewer_protocol_policy

    allowed_methods      = ["GET", "HEAD", "OPTIONS"]
    cached_methods       = ["GET", "HEAD"]
    compress             = true
    use_forwarded_values = false
    cache_policy_id      = "${var.cf_s3_origin_default_cache_policy_id}"
    lambda_function_association = {

      # Valid keys: viewer-request, origin-request, viewer-response, origin-response
      viewer-request = {
        lambda_arn   = "${var.lae_maintenance_and_redirects_fn_arn}"
        include_body = false
      }
      origin-request = {
        lambda_arn   = "${var.lae_index_rewrite_fn_arn}"
        include_body = false
      }
      origin-response = {
        lambda_arn = "${var.lae_add_security_headers_fn_arn}"
      }
    }
  }

  create_origin_access_control = var.create_origin_access_control
  origin_access_control = var.origin_access_control
  
  ordered_cache_behavior = local.all_ordered_behaviors

  logging_config = {
    bucket = "${var.logging_bucket_domain_name}"
    prefix = "${var.logs_prefix}"
  }

  viewer_certificate = {
    acm_certificate_arn      = aws_acm_certificate_validation.www_cert.certificate_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  tags = var.tags
}

####################
# Create AWS Certificate Manager
####################
resource "aws_acm_certificate" "www_cert" {
  domain_name       = var.site_domain_name
  validation_method = "DNS"

  tags = var.tags

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation
####################
resource "aws_acm_certificate_validation" "www_cert" {
  certificate_arn = aws_acm_certificate.www_cert.arn

  timeouts {
    create = "5m"
  }
}

####################
# Create AWS Route 53 Zone Record for Cloudfront 
####################
resource "aws_route53_record" "static_assets_cloudfront" {
  zone_id         = var.private_zone_id
  name            = var.site_domain_name
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = module.digital_multi_origin_cloudfront.cloudfront_distribution_domain_name
    zone_id                = module.digital_multi_origin_cloudfront.cloudfront_distribution_hosted_zone_id
    evaluate_target_health = false
  }
}
