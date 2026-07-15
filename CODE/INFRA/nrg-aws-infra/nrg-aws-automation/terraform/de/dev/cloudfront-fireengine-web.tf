####################
# Invoke Module to create WAF for CloudFront Distribution
####################
module "fireengine_web_cloudfront_waf"{
  source = "../../modules/waf"
  common_name_prefix = "${local.common_name_prefix}-fireengine_web_cloudfront"
  common_tags        = local.common_tags
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"
  ip_addresses       = data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.waf_nrg_ip_list
}
####################
# Create a VPC Origin for CloudFront Distribution
####################
resource "aws_cloudfront_vpc_origin" "fireengine_web_alb_origin" {
  vpc_origin_endpoint_config {
    name                   = "${local.common_name_prefix}-fe-web-alb-origin"
    arn                    = aws_alb.fireengine_web_lb.arn
    http_port              = 80
    https_port             = 443
    origin_protocol_policy = "https-only"
    origin_ssl_protocols {
      items    = ["TLSv1.2"]
      quantity = 1
    }
  }
}
####################
# CloudFront Distribution for Fireengine Web ALBs
####################
module "fireengine_cloudfront" {
  source = "terraform-aws-modules/cloudfront/aws"
  comment             = "CloudFront distribution for DE Fireengine"
  default_root_object = "index.html"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  web_acl_id          = module.fireengine_web_cloudfront_waf.waf_acl_arn
  
  default_cache_behavior = {
    target_origin_id       = "fireengine_web_alb"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD", "OPTIONS"]
    cached_methods         = ["GET", "HEAD"]
    compress               = true
    query_string           = true
    min_ttl                = 300
    default_ttl            = 300
    max_ttl                = 300
    use_forwarded_values = true
    cookies_forward      = "all"  
  }  
  logging_config = {
    bucket = module.de_application.s3_logs_bucket_domain_name
    prefix = "cloudfront"
  }
  origin = {
    fireengine_web_alb = {
      origin_id                = "fireengine_web_alb"
      domain_name              = aws_alb.fireengine_web_lb.dns_name
      vpc_origin_id            = aws_cloudfront_vpc_origin.fireengine_web_alb_origin.id
      custom_origin_config = {
        http_port              = 80
        https_port             = 443
        origin_protocol_policy = "https-only"
        origin_ssl_protocols   = ["TLSv1.2"]
      }
    }
  }
  viewer_certificate = {
    acm_certificate_arn      = aws_acm_certificate.fireengine_web_cert.arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-fireengine_web_cloudfront"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-fireengine_web_cloudfront"
    }
  )
  depends_on = [ module.de_application ]
}