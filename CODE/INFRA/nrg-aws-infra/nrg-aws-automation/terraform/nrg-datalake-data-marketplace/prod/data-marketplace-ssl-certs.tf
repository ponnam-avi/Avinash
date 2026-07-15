####################
# Create AWS Certificate Manager records for external certs for mktpl.nrg.com cert
####################
resource "aws_acm_certificate" "nrg_datalake_data_marketplace_mktpl_nrg_com_cert" {
  certificate_body  = local.external_ssl_certs.data_marketplace_mktpl_nrg_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.data_marketplace_mktpl_nrg_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.data_marketplace_mktpl_nrg_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-nrg-datalake-data-marketplace-mktpl-nrg-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-datalake-data-marketplace-mktpl-nrg-com-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for api.mktpl.nrg.com
####################
resource "aws_acm_certificate" "nrg_datalake_data_marketplace_api_nrg_com_cert" {
  certificate_body  = local.external_ssl_certs.api_nrg_com.certificate_body
  certificate_chain = local.external_ssl_certs.api_nrg_com.certificate_chain
  private_key       = local.external_ssl_certs.api_nrg_com.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-nrg-api-mktpl-nrg-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-api-mktpl-nrg-com-cert"
  })
}
