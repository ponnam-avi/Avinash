####################
# Create AWS Certificate Manager records for external certs for DE Fireengine web
####################
resource "aws_acm_certificate" "fireengine_web_cert" {
  domain_name       = local.fireengine_web_domain_name
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-fireengine-web-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-fireengine-web-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Validation for Fireengine web
####################
resource "aws_acm_certificate_validation" "fireengine_web" {
  certificate_arn = aws_acm_certificate.fireengine_web_cert.arn

  timeouts {
    create = "5m"
  }
}