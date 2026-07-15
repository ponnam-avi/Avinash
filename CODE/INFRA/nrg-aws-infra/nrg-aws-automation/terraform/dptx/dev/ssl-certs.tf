####################
# Create AWS Certificate Manager records for external certs for dev-api-oe.discountpowertx.com
####################
resource "aws_acm_certificate" "dev_api_oe_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.dev_api_oe_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.dev_api_oe_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.dev_api_oe_discountpowertx_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-dev-api-oe-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dev-api-oe-discountpowertx-com-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for dev-api-oam.discountpowertx.com
####################
resource "aws_acm_certificate" "dev_api_oam_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.dev_api_oam_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.dev_api_oam_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.dev_api_oam_discountpowertx_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-dev-api-oam-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dev-api-oam-discountpowertx-com-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for dev-oam.discountpowertx.com
####################
resource "aws_acm_certificate" "dev_oam_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.dev_oam_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.dev_oam_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.dev_oam_discountpowertx_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-dev-oam-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dev-oam-discountpowertx-com-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for dev-signup.discountpowertx.com
####################
resource "aws_acm_certificate" "dev_signup_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.dev_signup_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.dev_signup_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.dev_signup_discountpowertx_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-dev-signup-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dev-signup-discountpowertx-com-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for dev-shop.discountpowertx.com
####################
resource "aws_acm_certificate" "dev_shop_discountpowertx_com_cert" {
  certificate_body  = local.external_ssl_certs.dev_shop_discountpowertx_com_cert.certificate_body
  certificate_chain = local.external_ssl_certs.dev_shop_discountpowertx_com_cert.certificate_chain
  private_key       = local.external_ssl_certs.dev_shop_discountpowertx_com_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-dev-shop-discountpowertx-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dev-shop-discountpowertx-com-cert"
  })
}