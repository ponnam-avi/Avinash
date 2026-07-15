####################
# Create AWS Certificate Manager records for external certs for Reliant www
####################
resource "aws_acm_certificate" "nrg_stage_aem_premium_reliant_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_reliant_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_reliant_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_reliant_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-reliant-www-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-reliant-www-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for Reliant content
####################
resource "aws_acm_certificate" "nrg_stage_aem_premium_reliant_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_reliant_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_reliant_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_reliant_content_cert.private_key
 
  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-reliant-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-reliant-content-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for DE Canada www
####################
resource "aws_acm_certificate" "nrg_stage_aem_premium_de_canada_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_de_canada_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_de_canada_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_de_canada_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-de-canada-www-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-de-canada-www-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for DE Canada content
####################
resource "aws_acm_certificate" "nrg_stage_aem_premium_de_canada_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_de_canada_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_de_canada_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_de_canada_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-de-canada-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-de-canada-content-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for DE  www
####################
resource "aws_acm_certificate" "nrg_stage_aem_premium_de_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_de_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_de_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_de_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-de-www-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-de-www-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for DE content
####################
resource "aws_acm_certificate" "nrg_stage_aem_premium_de_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_de_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_de_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_de_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-de-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-de-content-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for csi
####################
resource "aws_acm_certificate" "nrg_stage_aem_premium_csi_cert" {
  certificate_body  = local.external_ssl_certs.aem_csi_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_csi_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_csi_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-csi-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-csi-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for NRG Assets
####################
resource "aws_acm_certificate" "nrg_stage_aem_premium_nrgassets_cert" {
  certificate_body  = local.external_ssl_certs.aem_nrgassets_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_nrgassets_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_nrgassets_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-nrgassets-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-nrgassets-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for Direct Energy Canada for Business
####################
resource "aws_acm_certificate" "nrg_stage_aem_premium_de_canada_business_cert" {
  certificate_body  = local.external_ssl_certs.aem_de_canada_business_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_de_canada_business_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_de_canada_business_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-de-canada-business-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-de-canada-business-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for www nrg - stg1-www.nrg.com
####################
resource "aws_acm_certificate" "nrg_stage_aem_premium_nrg_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_nrg_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_nrg_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_nrg_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-www-nrg-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-www-nrg-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager Certs for NRG AEM Managed WWW Public Sites - Default internal certs for testing
####################
resource "aws_acm_certificate" "nrg_aem_www" {
  domain_name       = "${local.project}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  subject_alternative_names = formatlist("%s.${local.zone_prefix}.${local.root_domain}", local.aem_public_domains)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for NRG AEM Managed WWW Public Sites
####################
resource "aws_acm_certificate_validation" "nrg_aem_www" {
  certificate_arn = aws_acm_certificate.nrg_aem_www.arn

  timeouts {
    create = "5m"
  }
}

####################
# AWS ACM Certs
####################

resource "aws_acm_certificate" "certs" {
  for_each = local.acm_certificates

  domain_name = each.value.domain

  subject_alternative_names = try(each.value.san, null)

  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-${each.key}"
    }
  )
}

resource "aws_acm_certificate_validation" "certs" {
  for_each = aws_acm_certificate.certs

  certificate_arn = each.value.arn

  validation_record_fqdns = [
    for dvo in each.value.domain_validation_options :
    dvo.resource_record_name
  ]
}
