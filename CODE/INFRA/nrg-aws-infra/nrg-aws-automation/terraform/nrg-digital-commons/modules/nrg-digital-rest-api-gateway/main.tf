####################
# Create AWS Public API Gateway Domain
####################
resource "aws_api_gateway_rest_api" "api_gw" {
  name        = "${var.api_gw_name}"
  description = "Public API Gateway for ${title(var.api_gw_name)}"

  endpoint_configuration {
    types = ["${var.endpoint_type}"]
  }

  tags = "${var.api_gw_tags}"
}

####################
# Create AWS Public API Gateway Custom Domain
####################
resource "aws_api_gateway_domain_name" "api_gw_domain" {
  regional_certificate_arn = aws_acm_certificate_validation.api_gw_cert_validation.certificate_arn
  domain_name              = "${var.api_gw_domain_name}"
  security_policy          = "${var.security_policy}"

  endpoint_configuration {
    types = ["${var.endpoint_type}"]
  }

  tags = "${var.api_gw_domain_tags}"
}


####################
# Create AWS Public API Gateway Custom Domain (External)
####################
resource "aws_api_gateway_domain_name" "api_gw_external_domain" {
  count = var.api_gw_external_domain_name != "" && var.api_gw_external_cert_arn != "" ? 1 : 0
  regional_certificate_arn = "${var.api_gw_external_cert_arn}"
  domain_name              = "${var.api_gw_external_domain_name}"
  security_policy          = "${var.security_policy}"

  endpoint_configuration {
    types = ["${var.endpoint_type}"]
  }

  tags = "${var.api_gw_domain_tags}"
}


####################
# Create AWS Route 53 Zone Record for API Gateway Custom Domain Name
####################
resource "aws_route53_record" "api_gw_route53" {
  zone_id = "${var.zone_id}"
  name    = aws_api_gateway_domain_name.api_gw_domain.domain_name
  type    = "${var.route53_record_type}"

  alias {
    //name                   = length(aws_api_gateway_domain_name.api_gw_domain) > 0 ? aws_api_gateway_domain_name.api_gw_domain[0].regional_domain_name : var.api_gw_vpc_endpoint_dns_name
    //zone_id                = length(aws_api_gateway_domain_name.api_gw_domain) > 0 ? aws_api_gateway_domain_name.api_gw_domain[0].regional_zone_id : var.api_gw_vpc_endpoint_hosted_zone_id
    name                   = aws_api_gateway_domain_name.api_gw_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.api_gw_domain.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Certificate Manager for API custom domain
####################                                
resource "aws_acm_certificate" "api_gw_cert" {
  domain_name       = "${var.cert_domain_name}"
  validation_method = "DNS"

  //subject_alternative_names = var.api_gw_vpc_endpoint_dns_name != "" ? [var.api_gw_vpc_endpoint_dns_name] : []

  tags = "${var.api_gw_cert_tags}"

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for API Gateway Custom Domain
####################
resource "aws_acm_certificate_validation" "api_gw_cert_validation" {
  certificate_arn = aws_acm_certificate.api_gw_cert.arn

  timeouts {
    create = "5m"
  }
}