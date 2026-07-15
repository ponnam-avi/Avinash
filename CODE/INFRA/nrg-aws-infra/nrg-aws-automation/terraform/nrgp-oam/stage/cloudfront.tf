####################
# CloudFront distribution WAF
####################
module "nrg_nrgp_oam_stage_cloudfront_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-cloudfront"
  common_tags        = local.common_tags
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list,
    local.azure_ranges
  )
}

####################
# CloudFront distribution for the OAM portal
####################
module "nrg_nrgp_oam_stage_cloudfront" {
  for_each            = toset(local.frontend_names)
  source              = "terraform-aws-modules/cloudfront/aws"
  version             = "2.9.3"

  aliases             = ["${local.frontend_parameters[each.key].domain_name}.${local.zone_prefix}.${local.root_domain}"]
  comment             = "CloudFront distribution for NRGP OAM portal ${each.key}"
  default_root_object = local.frontend_parameters[each.key].document_root
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  web_acl_id          = module.nrg_nrgp_oam_stage_cloudfront_waf.waf_acl_arn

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
      domain_name = aws_s3_bucket.nrg_nrgp_oam_stage_static_assets_bucket.bucket_regional_domain_name
      origin_path = "/${local.frontend_parameters[each.key].s3_subfolder}"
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
      response_page_path    = "/${local.frontend_parameters[each.key].document_root}"
    }
  }

  viewer_certificate = {
    acm_certificate_arn      = aws_acm_certificate_validation.nrg_nrgp_oam_stage_cloudfront_cert_validation[each.key].certificate_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-cloudfront-${each.key}"
    }
  )
}

####################
# TLS certificate for the OAM portal
####################
resource "aws_acm_certificate" "nrg_nrgp_oam_stage_cloudfront_cert" {
  for_each          = toset(local.frontend_names)
  domain_name       = "${local.frontend_parameters[each.key].domain_name}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-certificate-${each.key}"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Validation for the OAM portal TLS certificare
####################
resource "aws_acm_certificate_validation" "nrg_nrgp_oam_stage_cloudfront_cert_validation" {
  for_each        = toset(local.frontend_names)
  certificate_arn = aws_acm_certificate.nrg_nrgp_oam_stage_cloudfront_cert[each.key].arn

  timeouts {
    create = "1m"
  }
}

####################
# Route53 record for the OAM portal CloudFront distribution
####################
resource "aws_route53_record" "nrg_nrgp_oam_stage_cloudfront_r53_record" {
  for_each        = toset(local.frontend_names)
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_stage.outputs.homeprotection_stage_private_zone_id
  name            = local.frontend_parameters[each.key].domain_name
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = module.nrg_nrgp_oam_stage_cloudfront[each.key].cloudfront_distribution_domain_name
    zone_id                = module.nrg_nrgp_oam_stage_cloudfront[each.key].cloudfront_distribution_hosted_zone_id
    evaluate_target_health = false
  }
}
