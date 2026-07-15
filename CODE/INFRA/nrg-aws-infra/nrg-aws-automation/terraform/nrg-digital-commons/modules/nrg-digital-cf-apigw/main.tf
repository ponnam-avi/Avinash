module "public_api_gw_cloudfront" {
    source = "terraform-aws-modules/cloudfront/aws"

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

# S3 Origin
  origin = {
   "ops_bucket" = { 
      origin_access_control_id = "${var.ops_bucket_origin_access_control_id}"
      domain_name = "${var.ops_bucket_domain_name}"
      origin_path = "/${var.ops_bucket_config_folder}"
    }
  }

# Custom Origins for API Gateways
  dynamic "origin" {
    for_each = var.api_gateways != null ? { for api_gw_cf in var.api_gateways : api_gw_cf.api_gw_name => api_gw_cf } : {}
    content {
      domain_name              = "${each.value.api_gw_domain_name}"
      origin_id                = "api-${each.value.api_gw_domain_name}"
      origin_path              = "${each.value.api_gw_origin_path}"
      custom_origin_config = {
        http_port              = 80
        https_port             = 443
        origin_protocol_policy = "https-only"
        origin_ssl_protocols   = ["TLSv1.2"]
      }
    }
 }
  
  default_cache_behavior = concat([{
    target_origin_id       = "ops_bucket"
    viewer_protocol_policy = var.viewer_protocol_policy
    path_pattern           = "/robots.txt"
    target_origin_id       = "ops_bucket"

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
  }])

  dynamic "ordered_cache_behavior" {
    for_each = { for api_gw_cf in var.create_api_gw_cloudfronts : api_gw_cf.api_gw_name => api_gw_cf} 
      path_pattern           = "/api-${each.value}/*"
      target_origin_id       = each.value
      viewer_protocol_policy = "redirect-to-https"
      allowed_methods        = ["GET", "HEAD", "OPTIONS", "POST", "PUT", "PATCH", "DELETE"]
      cached_methods         = ["GET", "HEAD"]

      forwarded_values {
        query_string = true
        cookies {
          forward = "none"
        }
        headers = ["Authorization"]
      }
        min_ttl = 0
        default_ttl = 10
        max_ttl = 60
    }
  
  logging_config = {
    bucket = "${var.logging_bucket_domain_name}"
    prefix = "${var.logs_prefix}"
  }
    
   custom_error_response = "${var.custom_error_response}"

  viewer_certificate = {
    acm_certificate_arn = aws_acm_certificate_validation.www_cert.certificate_arn
    ssl_support_method  = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }
  tags = "${var.cloudfront_tags}"
}

###################
Get Terraform State from infrastructure-nrg-shared-network Workspaceapp_secrets_manager_access_policy_doc

###################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace_core" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}


# ####################
# Invoke Module to create api gateways for Cloudfront
# ####################
module "public_api_gateways" {
    source = "app.terraform.io/nrg-digital/digital-rest-api-gateway-regional/aws"   
    
    for_each = var.public_rest_api_gateways
    api_gw_name = "${var.common_name_prefix}-${each.value}-apigw"
    api_gw_tags = merge(var.common_tags,{
        Name           = "${var.common_name_prefix}-${each.value}-apigw"
        OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.value}-apigw"
    })
    api_gw_domain_name = "${each.value}.${var.zone_prefix}.${var.root_domain}"
    api_gw_domain_tags = merge(var.common_tags, {
        Name           = "${var.common_name_prefix}-${each.value}-apigw-custom-domain"
        OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.value}-apigw-custom-domain"
    })
    zone_id = "${var.private_zone_id}"
    cert_domain_name = "${each.value}.${var.zone_prefix}.${var.root_domain}"
    certificate_tags = merge(var.common_tags,{
        Name           = "${var.common_name_prefix}-${each.value}-apigw-cert"
        OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.value}-apigw-cert"
    })
}

# ####################
# Invoke Module to create WAF for Cloudfront
# ####################

module "cloudfront_waf" {
  source = "../../../modules/waf"

  common_name_prefix = "${var.common_name_prefix}-cloudfront"
  common_tags        = var.common_tags
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list
  )
}

####################
# Create AWS Certificate Manager
####################
resource "aws_acm_certificate" "www_cert" {
  domain_name       = "${var.site_domain_name}"
  validation_method = "DNS"

  tags = "${var.certificate_tags}"

  lifecycle {
    create_before_destroy = true
  }
}


###################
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
resource "aws_route53_record" "api_gw_cloudfront" {
  zone_id         = "${var.private_zone_id}"
  name            = "${var.site_domain_name}"
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = module.api_cloudfront.cloudfront_distribution_domain_name
    zone_id                = module.api_cloudfront.cloudfront_distribution_hosted_zone_id
    evaluate_target_health = false
  }
}