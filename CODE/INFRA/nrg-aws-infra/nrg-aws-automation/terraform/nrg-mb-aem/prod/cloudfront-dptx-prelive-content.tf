module "nrg_aem_dptx_prelive_content_cloudfront" {
  source = "terraform-aws-modules/cloudfront/aws"
version = "5.0.1"

  aliases             = ["prelive-content.discountpowertx.com"]
  comment             = "CloudFront distribution for NRG AEM dptx content Site"
  default_root_object = "index.html"
  enabled             = true
  http_version        = "http2"
  is_ipv6_enabled     = false
  price_class         = "PriceClass_100"
  retain_on_delete    = false
  wait_for_deployment = true
  #web_acl_id          = module.nrg_aem_www_sites_cloudfront.waf_acl_arn
  web_acl_id          = data.terraform_remote_state.nrg_digital_apis_prod_workspace.outputs.digital_prelive_cloudfront_wafv2_acl_arn

  default_cache_behavior = {
    target_origin_id       = "aem_dptx_content_alb"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD", "OPTIONS", "PUT", "PATCH", "POST", "DELETE"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true
    use_forwarded_values = false
    cache_policy_id = "${aws_cloudfront_cache_policy.dptx-cf-aem-alb-origin-cache-policy-prelive.id}"
  }
  

  logging_config = {
    bucket = aws_s3_bucket.nrg_prod_aem_logs.bucket_domain_name
    prefix = "cloudfront"
  }

  origin = {
    aem_dptx_content_alb = {
      origin_id   = "aem_dptx_content_alb"
      domain_name = aws_alb.nrg_prod_prelive_www_dispatcher_lb.dns_name
      custom_header = [ {
        name  = jsondecode(local.nrg_aem_mb_custom_header_kv).headername
        value = jsondecode(local.nrg_aem_mb_custom_header_kv).headervalue
      } ]
      custom_origin_config = {
        http_port              = 80
        https_port             = 443
        origin_protocol_policy = "https-only"
        origin_ssl_protocols   = ["TLSv1.2"]
      }
    }
  }

  viewer_certificate = {
    #acm_certificate_arn      = aws_acm_certificate.nrg_aem_mb_dptx_content_prelive_cert.arn
    acm_certificate_arn      = aws_acm_certificate_validation.prelive_certs["prelive_discountpowertx_content"].certificate_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  custom_error_response = [{
    error_code         = 404
    response_code      = 404
    response_page_path = "/en/page-not-found"
    }
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-dptx-content-cloudfront"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dptx-content-cloudfront"
    }
  )
}