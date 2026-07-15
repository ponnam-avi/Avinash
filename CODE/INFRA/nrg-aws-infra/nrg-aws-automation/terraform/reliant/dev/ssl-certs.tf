####################
# Create AWS Certificate Manager records for external certs for dev-oam.reliant.com
####################
resource "aws_acm_certificate" "dev_oam_reliant_com_cert" {
  certificate_body  = local.external_ssl_certs.dev_oam_reliant_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.dev_oam_reliant_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.dev_oam_reliant_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-dev-oam-reliant-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dev-oam-reliant-com-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for dev-api-oam.reliant.com
####################
resource "aws_acm_certificate" "dev_api_oam_reliant_com_cert" {
  certificate_body  = local.external_ssl_certs.dev_api_oam_reliant_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.dev_api_oam_reliant_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.dev_api_oam_reliant_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-dev-api-oam-reliant-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dev-api-oam-reliant-com-cert"
  })
}
