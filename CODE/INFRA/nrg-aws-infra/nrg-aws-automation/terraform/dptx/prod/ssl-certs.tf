####################
# Create AWS Certificate Manager records for external certs for api-oe.discountpowertx.com
####################
resource "aws_acm_certificate" "api_oe_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.api_oe_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.api_oe_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.api_oe_discountpowertx_com_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-api-oe-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-api-oe-discountpowertx-com-cert"
  })
}
#####################
# Create AWS Certificate Manager records for external certs for api-oam.discountpowertx.com
#####################
resource "aws_acm_certificate" "api_oam_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.api_oam_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.api_oam_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.api_oam_discountpowertx_com_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-api-oam-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-api-oam-discountpowertx-com-cert"
  })
}
####################
# Create AWS Certificate Manager records for external certs for oam.discountpowertx.com
####################
resource "aws_acm_certificate" "oam_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.oam_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.oam_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.oam_discountpowertx_com_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-oam-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oam-discountpowertx-com-cert"
  })
}
#####################
# Create AWS Certificate Manager records for external certs for signup.discountpowertx.com
#####################
resource "aws_acm_certificate" "signup_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.signup_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.signup_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.signup_discountpowertx_com_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-signup-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-signup-discountpowertx-com-cert"
  })
}
####################
# Create AWS Certificate Manager records for external certs for shop.discountpowertx.com
####################
resource "aws_acm_certificate" "shop_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.shop_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.shop_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.shop_discountpowertx_com_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-shop-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-shop-discountpowertx-com-cert"
  })
}