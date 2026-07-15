module "nrg_datalake_data_marketplace_cloudfront_public" {
  source = "terraform-aws-modules/cloudfront/aws"
  version = "2.9.3"

  aliases             = local.data_mktpl_public_domain
  comment             = "CloudFront distributino for Data Marketplace"
  default_root_object = "index.html"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  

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
  }

  logging_config = {
    bucket = aws_s3_bucket.nrg_datalake_data_marketplace_logs.bucket_domain_name
    prefix = "cloudfront/"
  }

  origin = {
    s3_bucket = {
      domain_name = aws_s3_bucket.nrg_datalake_data_marketplace_static_assets.bucket_regional_domain_name
      s3_origin_config = {
        origin_access_identity = "s3_bucket_identity"
      }
    }
  }

  custom_error_response = {
    404 = {
      error_caching_min_ttl = "10"
      error_code            = "404"
      response_code         = "200"
      response_page_path    = "/index.html"
    }
  }

  viewer_certificate = {
    acm_certificate_arn = aws_acm_certificate.nrg_datalake_data_marketplace_mktpl_nrg_com_cert.arn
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