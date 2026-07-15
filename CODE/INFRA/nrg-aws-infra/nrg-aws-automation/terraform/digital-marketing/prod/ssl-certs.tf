#####################
# Create AWS Certificate Manager records for external certs for wheelock.nrg.com
#####################
resource "aws_acm_certificate" "wheelock_nrg_com_cert" {
  certificate_body  = local.external_ssl_certs.wheelock_nrg_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.wheelock_nrg_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.wheelock_nrg_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-wheelock-nrg-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-wheelock-nrg-com-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for leads.nrg.com
####################
resource "aws_acm_certificate" "leads_nrg_com_cert" {
  certificate_body  = local.external_ssl_certs.leads_nrg_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.leads_nrg_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.leads_nrg_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-leads-nrg-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-leads-nrg-com-cert"
  })
}
