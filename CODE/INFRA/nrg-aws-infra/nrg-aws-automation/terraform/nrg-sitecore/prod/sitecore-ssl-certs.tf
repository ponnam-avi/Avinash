####################
# Create AWS Certificate Manager records for external certs for Cloudfront SAN cert
####################
resource "aws_acm_certificate" "nrg_sitecore_cloudfront_san_cert" {
  certificate_body  = local.external_ssl_certs.sitecore_cloudfront_san_cert.certificate_body
  certificate_chain = local.external_ssl_certs.sitecore_cloudfront_san_cert.certificate_chain
  private_key       = local.external_ssl_certs.sitecore_cloudfront_san_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-nrg-sitecore-cloudfront-san-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sitecore-cloudfront-san-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for mod.nrgenergy.com
####################
resource "aws_acm_certificate" "nrg_sitecore_mod_nrgenergy_com_cert" {
  certificate_body  = local.external_ssl_certs.mod_nrgenergy_com.certificate_body
  certificate_chain = local.external_ssl_certs.mod_nrgenergy_com.certificate_chain
  private_key       = local.external_ssl_certs.mod_nrgenergy_com.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-nrg-sitecore-mod-nrgenergy-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sitecore-mod-nrgenergy-com-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for brandguide.nrg.com
####################
resource "aws_acm_certificate" "nrg_sitecore_brandguide_nrg_com_cert" {
  certificate_body  = local.external_ssl_certs.brandguide_nrg_com.certificate_body
  certificate_chain = local.external_ssl_certs.brandguide_nrg_com.certificate_chain
  private_key       = local.external_ssl_certs.brandguide_nrg_com.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-nrg-sitecore-brandguide-nrg-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sitecore-brandguide-nrg-com-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for brand.greenmountain.com
####################
resource "aws_acm_certificate" "nrg_sitecore_brand_greenmountain_com_cert" {
  certificate_body  = local.external_ssl_certs.brand_greenmountain_com.certificate_body
  certificate_chain = local.external_ssl_certs.brand_greenmountain_com.certificate_chain
  private_key       = local.external_ssl_certs.brand_greenmountain_com.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-nrg-sitecore-brand-greenmountain-com-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sitecore-brand-greenmountain-com-cert"
  })
}

####################
# Create AWS Certificate Manager for NRG Sitecore Prelive Sites
####################
resource "aws_acm_certificate" "nrg_sitecore_prod_prelive_sites" {
  for_each = toset(concat(local.sitecore_internal_domains, local.sitecore_public_domains))

  domain_name       = "${each.key}-${local.sitecore_prelive_suffix}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrg-sitecore-${each.key}-${local.sitecore_prelive_suffix}-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sitecore-${each.key}-${local.sitecore_prelive_suffix}-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Manager for NRG Sitecore Managed Internal Private Sites
####################
resource "aws_acm_certificate" "nrg_sitecore_prod_internal_sites" {
  for_each = toset(local.sitecore_internal_domains)

  domain_name       = "${each.key}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrg-sitecore-${each.key}-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sitecore-${each.key}-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for NRG Sitecore Managed Internal Private Sites
####################
resource "aws_acm_certificate_validation" "nrg_sitecore_prod_internal_sites" {
  for_each = toset(local.sitecore_internal_domains)

  certificate_arn = aws_acm_certificate.nrg_sitecore_prod_internal_sites[each.key].arn

  timeouts {
    create = "5m"
  }
}
