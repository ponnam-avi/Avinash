####################
# CloudFront distribution WAF for the GoalZero product assets
####################
module "nrg_nrgp_gz_prod_cloudfront_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-cloudfront"
  common_tags        = local.common_tags
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list
  )
}

####################
# CloudFront distribution for the GoalZero product assets
####################
module "nrg_nrgp_gz_prod_product_assets_cloudfront" {
  source              = "terraform-aws-modules/cloudfront/aws"
  version             = "2.9.3"

  aliases             = ["${local.product_assets_domain_name}.${local.zone_prefix}.${local.root_domain}"]
  comment             = "CloudFront distribution for GoalZero product assets"
  default_root_object = "index.html"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  web_acl_id          = module.nrg_nrgp_gz_prod_cloudfront_waf.waf_acl_arn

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

  origin = {
    s3_bucket = {
      domain_name = aws_s3_bucket.nrg_nrgp_gz_prod_product_assets_bucket.bucket_regional_domain_name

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
    acm_certificate_arn      = aws_acm_certificate_validation.nrg_nrgp_gz_prod_product_assets_cloudfront_cert_validation.certificate_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-product-assets"
      OWResourceName = "${local.resource_name_prefix}-cloudfront-product-assets"
    }
  )
}

####################
# TLS certificate for the GoalZero product assets distribution
####################
resource "aws_acm_certificate" "nrg_nrgp_gz_prod_product_assets_cloudfront_cert" {
  domain_name       = "${local.product_assets_domain_name}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-product-assets"
      OWResourceName = "${local.resource_name_prefix}-certificate-product-assets"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Validation for the GoalZero product assets distribution TLS certificare
####################
resource "aws_acm_certificate_validation" "nrg_nrgp_gz_prod_product_assets_cloudfront_cert_validation" {
  certificate_arn = aws_acm_certificate.nrg_nrgp_gz_prod_product_assets_cloudfront_cert.arn

  timeouts {
    create = "1m"
  }
}

####################
# Route53 record for the GoalZero product assets distribution
####################
resource "aws_route53_record" "nrg_nrgp_gz_prod_product_assets_cloudfront_r53_record" {
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_prod.outputs.homeprotection_prod_private_zone_id
  name            = local.product_assets_domain_name
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = module.nrg_nrgp_gz_prod_product_assets_cloudfront.cloudfront_distribution_domain_name
    zone_id                = module.nrg_nrgp_gz_prod_product_assets_cloudfront.cloudfront_distribution_hosted_zone_id
    evaluate_target_health = false
  }
}
