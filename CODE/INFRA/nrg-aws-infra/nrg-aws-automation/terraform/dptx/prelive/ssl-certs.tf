####################
# Create AWS Certificate Manager records for external certs for prelive-api-oe.discountpowertx.com
####################
resource "aws_acm_certificate" "prelive_api_oe_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.prelive_api_oe_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.prelive_api_oe_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.prelive_api_oe_discountpowertx_com_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-prelive-api-oe-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-api-oe-discountpowertx-com-cert"
  })
}
####################
# Create AWS Certificate Manager records for external certs for prelive-api-oam.discountpowertx.com
####################
resource "aws_acm_certificate" "prelive_api_oam_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.prelive_api_oam_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.prelive_api_oam_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.prelive_api_oam_discountpowertx_com_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-prelive-api-oam-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-api-oam-discountpowertx-com-cert"
  })
}
####################
# Create AWS Certificate Manager records for external certs for prelive-oam.discountpowertx.com
####################
resource "aws_acm_certificate" "prelive_oam_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.prelive_oam_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.prelive_oam_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.prelive_oam_discountpowertx_com_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-prelive-oam-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-oam-discountpowertx-com-cert"
  })
}
####################
# Create AWS Certificate Manager records for external certs for prelive-signup.discountpowertx.com
####################
resource "aws_acm_certificate" "prelive_signup_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.prelive_signup_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.prelive_signup_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.prelive_signup_discountpowertx_com_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-prelive-signup-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-signup-discountpowertx-com-cert"
  })
}
####################
# Create AWS Certificate Manager records for external certs for prelive-shop.discountpowertx.com
####################
resource "aws_acm_certificate" "prelive_shop_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.prelive_shop_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.prelive_shop_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.prelive_shop_discountpowertx_com_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-prelive-shop-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-shop-discountpowertx-com-cert"
  })
}