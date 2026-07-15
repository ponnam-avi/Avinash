module "nrg_static_assets_cloudfront" {
  source = "terraform-aws-modules/cloudfront/aws"
  version = "5.0.1"
  aliases             = "${var.aliases}"
  comment             = "${var.comment}"
  default_root_object = "${var.default_root}"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "${var.price_class}"
  retain_on_delete    = false
  wait_for_deployment = true
  web_acl_id          = "${var.waf_acl_arn}"

  origin = merge ({
    "app_bucket" = {
      origin_access_control_id = "${var.app_bucket_origin_access_control_id}"
      domain_name = "${var.app_bucket_domain_name}"
    }

    "ops_bucket" = {
      origin_access_control_id = "${var.ops_bucket_origin_access_control_id}"
      domain_name = "${var.ops_bucket_domain_name}"
      origin_path = "/${var.ops_bucket_config_folder}"
    }
  } , var.additional_origins_map)
  
  default_cache_behavior = {
    target_origin_id       = "app_bucket"
    viewer_protocol_policy = var.viewer_protocol_policy

    allowed_methods = ["GET", "HEAD", "OPTIONS"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    use_forwarded_values = false
    cache_policy_id = "${var.cf_s3_origin_default_cache_policy_id}"    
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
  ordered_cache_behavior = concat([{
    path_pattern           = "/robots.txt"
    target_origin_id       = "ops_bucket"
    viewer_protocol_policy = var.viewer_protocol_policy

    allowed_methods = ["GET", "HEAD", "OPTIONS"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    use_forwarded_values = false
    cache_policy_id = var.cf_s3_origin_robots_cache_policy_id == "" ? var.cf_s3_origin_default_cache_policy_id : var.cf_s3_origin_robots_cache_policy_id
    },
    {
      path_pattern           = "/favicon.ico"
      target_origin_id       = "ops_bucket"
      viewer_protocol_policy = var.viewer_protocol_policy

      allowed_methods = ["GET", "HEAD", "OPTIONS"]
      cached_methods  = ["GET", "HEAD"]
      compress        = true
      use_forwarded_values = false
      cache_policy_id = var.cf_s3_origin_favicon_cache_policy_id == "" ? var.cf_s3_origin_default_cache_policy_id : var.cf_s3_origin_favicon_cache_policy_id
  }], var.additional_ordered_cache_behaviors)

  logging_config = {
    bucket = "${var.logging_bucket_domain_name}"
    prefix = "${var.logs_prefix}"
  }

  custom_error_response = "${var.custom_error_response}"

  viewer_certificate = {
    acm_certificate_arn = var.external_acm_cert_arn != "" ? var.external_acm_cert_arn : aws_acm_certificate_validation.www_cert[0].certificate_arn
    ssl_support_method  = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  tags = "${var.cloudfront_tags}"
}

####################
# Create AWS Certificate Manager
####################
resource "aws_acm_certificate" "www_cert" {
  count = var.external_acm_cert_arn != "" ? 0 : 1  // Do not create ACM cert if external cert ARN is provided
  domain_name       = "${var.site_domain_name}"
  validation_method = "DNS"

  tags = "${var.certificate_tags}"

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation
####################
resource "aws_acm_certificate_validation" "www_cert" {
  count = var.external_acm_cert_arn != "" ? 0 : 1 // Do not create validation if external cert ARN is provided
  certificate_arn = aws_acm_certificate.www_cert[0].arn

  timeouts {
    create = "5m"
  }
}

####################
# Create AWS Route 53 Zone Record for Cloudfront 
####################
resource "aws_route53_record" "static_assets_cloudfront" {
  count = var.external_acm_cert_arn != "" ? 0 : 1 // Do not create Route 53 record if external cert ARN is provided
  zone_id         = "${var.private_zone_id}"
  name            = "${var.site_domain_name}"
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = module.nrg_static_assets_cloudfront.cloudfront_distribution_domain_name
    zone_id                = module.nrg_static_assets_cloudfront.cloudfront_distribution_hosted_zone_id
    evaluate_target_health = false
  }
}