module "nrg_sitecore_cloudfront" {
  source = "terraform-aws-modules/cloudfront/aws"

  aliases             = formatlist("%s.${local.zone_prefix}.${local.root_domain}", local.sitecore_public_domains)
  comment             = "CloudFront distributino for NRG Sitecore WWW Sites"
  default_root_object = "index.html"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  web_acl_id          = module.nrg_sitecore_www_sites_cloudfront.waf_acl_arn

  default_cache_behavior = {
    target_origin_id       = "sitecore_alb"
    viewer_protocol_policy = "allow-all"

    allowed_methods = ["GET", "HEAD", "OPTIONS"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    query_string    = true
  }

  logging_config = {
    bucket = aws_s3_bucket.nrg_sitecore_logs.bucket_domain_name
    prefix = "cloudfront/"
  }

  origin = {
    sitecore_alb = {
      origin_id   = "sitecore_alb"
      domain_name = aws_alb.nrg_sandbox_content_delivery_lb.dns_name
      custom_origin_config = {
        http_port              = 80
        https_port             = 443
        origin_protocol_policy = "match-viewer"
        origin_ssl_protocols   = ["TLSv1", "TLSv1.1", "TLSv1.2"]
      }
    }
  }

  viewer_certificate = {
    acm_certificate_arn = aws_acm_certificate_validation.nrg_sitecore_www.certificate_arn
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
# Create AWS Certificate Manager for Data Marketplace POC
####################
resource "aws_acm_certificate" "nrg_sitecore_www" {
  domain_name       = "${local.project}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  subject_alternative_names = formatlist("%s.${local.zone_prefix}.${local.root_domain}", local.sitecore_public_domains)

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
# Create AWS Certificate Validation for Data Marketplace POC
####################
resource "aws_acm_certificate_validation" "nrg_sitecore_www" {
  certificate_arn = aws_acm_certificate.nrg_sitecore_www.arn

  timeouts {
    create = "5m"
  }
}


####################
# Create AWS Route 53 Zone Record for Cloudfront
####################
resource "aws_route53_record" "nrg_sitecore_cloudfront" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_sandbox_private_zone_id
  name    = local.project
  # Need to iterate over all sites in local.sitecore_public_domains
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = module.nrg_sitecore_cloudfront.cloudfront_distribution_domain_name
    zone_id                = module.nrg_sitecore_cloudfront.cloudfront_distribution_hosted_zone_id
    evaluate_target_health = false
  }
}
