####################
# Create AWS Certificate Manager records for external certs for stg-api-oe.discountpowertx.com
####################
resource "aws_acm_certificate" "stg_api_oe_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.stg_api_oe_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.stg_api_oe_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.stg_api_oe_discountpowertx_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-stg-api-oe-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-stg-api-oe-discountpowertx-com-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for stg-api-oam.discountpowertx.com
####################
resource "aws_acm_certificate" "stg_api_oam_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.stg_api_oam_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.stg_api_oam_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.stg_api_oam_discountpowertx_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-stg-api-oam-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-stg-api-oam-discountpowertx-com-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for stg-oam.discountpowertx.com
####################
resource "aws_acm_certificate" "stg_oam_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.stg_oam_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.stg_oam_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.stg_oam_discountpowertx_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-stg-oam-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-stg-oam-discountpowertx-com-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for stg-signup.discountpowertx.com
####################
resource "aws_acm_certificate" "stg_signup_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.stg_signup_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.stg_signup_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.stg_signup_discountpowertx_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-stg-signup-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-stg-signup-discountpowertx-com-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for stg-shop.discountpowertx.com
####################
resource "aws_acm_certificate" "stg_shop_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.stg_shop_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.stg_shop_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.stg_shop_discountpowertx_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-stg-shop-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-stg-shop-discountpowertx-com-cert"
  })
}