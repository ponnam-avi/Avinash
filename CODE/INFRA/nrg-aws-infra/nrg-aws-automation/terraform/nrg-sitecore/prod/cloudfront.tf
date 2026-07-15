module "nrg_sitecore_cloudfront" {
  source = "terraform-aws-modules/cloudfront/aws"
  version = "2.9.3"
  aliases             = local.sitecore_cloudfront_fqdns
  comment             = "CloudFront distribution for NRG Sitecore WWW Sites"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  # Removed for launch
  # web_acl_id          = module.nrg_sitecore_www_sites_cloudfront.waf_acl_arn

  default_cache_behavior = {
    target_origin_id       = "sitecore_alb"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD", "OPTIONS"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    query_string    = true

    use_forwarded_values = true
    query_string         = true
    headers              = ["Host"]
  }

  logging_config = {
    bucket = aws_s3_bucket.nrg_prod_sitecore_logs.bucket_domain_name
    prefix = "cloudfront"
  }

  origin = {
    sitecore_alb = {
      origin_id   = "sitecore_alb"
      domain_name = aws_alb.nrg_prod_content_delivery_external_sites_lb.dns_name
      custom_origin_config = {
        http_port              = 80
        https_port             = 443
        origin_protocol_policy = "https-only"
        origin_ssl_protocols   = ["TLSv1", "TLSv1.1", "TLSv1.2"]
      }
    }
  }

  viewer_certificate = {
    acm_certificate_arn      = aws_acm_certificate.nrg_sitecore_cloudfront_san_cert.arn
    ssl_support_method       = "sni-only"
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
