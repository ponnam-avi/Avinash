####################
# Create AWS Certificate Manager records for external certs for signup.reliant.com
####################
resource "aws_acm_certificate" "signup_reliant_com_cert" {
  certificate_body  = local.external_ssl_certs.signup_reliant_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.signup_reliant_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.signup_reliant_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-signup-reliant-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-signup-reliant-com-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for api.reliant.com
####################
resource "aws_acm_certificate" "api_reliant_com_cert" {
  certificate_body  = local.external_ssl_certs.api_reliant_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.api_reliant_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.api_reliant_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-api-reliant-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-api-reliant-com-cert"
  })
}
