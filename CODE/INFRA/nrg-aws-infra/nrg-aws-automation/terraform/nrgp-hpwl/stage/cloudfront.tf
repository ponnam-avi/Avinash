####################
# Invoke Module to create WAF for CloudFront Distribution
####################
module "homeprotection_stage_nrgp_hpwl_waf_cloudfront" {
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
# Invoke Module to create CloudFront Distribution
####################
module "homeprotection_stage_nrgp_hpwl_cloudfront" {
  source              = "terraform-aws-modules/cloudfront/aws"
  version             = "2.9.3"

  aliases             = ["${local.project}.${local.zone_prefix}.${local.root_domain}"]
  comment             = "CloudFront distribution for NRG Protects HPWL project frontend"
  default_root_object = "index.html"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  web_acl_id          = module.homeprotection_stage_nrgp_hpwl_waf_cloudfront.waf_acl_arn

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
      domain_name = aws_s3_bucket.homeprotection_stage_nrgp_hwpl_s3_static_assets.bucket_regional_domain_name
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
    acm_certificate_arn = aws_acm_certificate_validation.homeprotection_stage_nrgp_hpwl_cloudfront.certificate_arn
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
# Create AWS Certificate for NRG Protects HPWL CloudFront Distribution
####################
resource "aws_acm_certificate" "homeprotection_stage_nrgp_hpwl_cloudfront" {
  domain_name       = "${local.project}.${local.zone_prefix}.${local.root_domain}"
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
# Create AWS Certificate Validation for NRG Protects HPWL Certificate
####################
resource "aws_acm_certificate_validation" "homeprotection_stage_nrgp_hpwl_cloudfront" {
  certificate_arn = aws_acm_certificate.homeprotection_stage_nrgp_hpwl_cloudfront.arn

  timeouts {
    create = "5m"
  }
}

####################
# Create AWS Route 53 Zone Record for Cloudfront
####################
resource "aws_route53_record" "homeprotection_stage_nrgp_hpwl_cloudfront" {
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_stage.outputs.homeprotection_stage_private_zone_id
  name            = local.project
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = module.homeprotection_stage_nrgp_hpwl_cloudfront.cloudfront_distribution_domain_name
    zone_id                = module.homeprotection_stage_nrgp_hpwl_cloudfront.cloudfront_distribution_hosted_zone_id
    evaluate_target_health = false
  }
}
