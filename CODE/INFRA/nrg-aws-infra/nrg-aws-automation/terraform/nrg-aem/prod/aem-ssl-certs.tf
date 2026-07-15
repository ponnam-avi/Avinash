####################
# Create AWS Certificate Manager records for external certs for Reliant www
####################
resource "aws_acm_certificate" "nrg_prod_aem_premium_reliant_www_cert" {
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
resource "aws_acm_certificate" "nrg_prod_aem_premium_reliant_content_cert" {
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
# Create AWS Certificate Manager records for external certs for Reliant prelive-www
####################
resource "aws_acm_certificate" "nrg_prod_aem_premium_reliant_prelive_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_reliant_prelive_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_reliant_prelive_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_reliant_prelive_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-reliant-prelive-www-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-reliant-prelive-www-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for Reliant prelive-content
####################
resource "aws_acm_certificate" "nrg_prod_aem_premium_reliant_prelive_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_reliant_prelive_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_reliant_prelive_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_reliant_prelive_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-reliant-prelive-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-reliant-prelive-content-cloudfront-cert"
  })
}


####################
# Create AWS Certificate Manager records for external certs for DE Canada www
####################
resource "aws_acm_certificate" "nrg_prod_aem_premium_de_canada_www_cert" {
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
# Create AWS Certificate Manager records for external certs for DE Canada Content
####################
resource "aws_acm_certificate" "nrg_prod_aem_premium_de_canada_content_cert" {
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
# Create AWS Certificate Manager records for external certs for DE Canada prelive www
####################
resource "aws_acm_certificate" "nrg_prod_aem_premium_de_canada_prelive_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_de_canada_prelive_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_de_canada_prelive_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_de_canada_prelive_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-de-canada-prelive-www-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-de-canada-prelive-www-cloudfront-cert"
  })
}


####################
# Create AWS Certificate Manager records for external certs for DE Canada content
####################
resource "aws_acm_certificate" "nrg_prod_aem_premium_de_canada_prelive_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_de_canada_prelive_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_de_canada_prelive_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_de_canada_prelive_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-de-canada-prelive-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-de-canada-prelive-content-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for DE www
####################
resource "aws_acm_certificate" "nrg_prod_aem_premium_de_www_cert" {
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
# Create AWS Certificate Manager records for external certs for DE Content
####################
resource "aws_acm_certificate" "nrg_prod_aem_premium_de_content_cert" {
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
# Create AWS Certificate Manager records for external certs for DE prelive www
####################
resource "aws_acm_certificate" "nrg_prod_aem_premium_de_prelive_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_de_prelive_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_de_prelive_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_de_prelive_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-de-prelive-www-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-de-prelive-www-cloudfront-cert"
  })
}


####################
# Create AWS Certificate Manager records for external certs for DE content
####################
resource "aws_acm_certificate" "nrg_prod_aem_premium_de_prelive_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_de_prelive_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_de_prelive_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_de_prelive_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-de-prelive-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-de-prelive-content-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for csi
####################
resource "aws_acm_certificate" "nrg_prod_aem_premium_csi_cert" {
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
# Create AWS Certificate Manager records for external certs for NRG Assets prelive
####################
resource "aws_acm_certificate" "nrg_prod_aem_premium_nrgassets_prelive_cert" {
  certificate_body  = local.external_ssl_certs.aem_nrgassets_prelive_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_nrgassets_prelive_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_nrgassets_prelive_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-nrgassets-prelive-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-nrgassets-prelive-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for Direct Energy Canada Business Prelive
####################
resource "aws_acm_certificate" "nrg_prelive_aem_premium_de_canada_business_cert" {
  certificate_body  = local.external_ssl_certs.aem_de_canada_prelive_business_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_de_canada_prelive_business_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_de_canada_prelive_business_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-de-canada-business-prelive-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-de-canada-business-prelive-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for Direct Energy Canada Business Prod
####################
resource "aws_acm_certificate" "nrg_prod_aem_premium_de_canada_business_cert" {
  certificate_body  = local.external_ssl_certs.aem_de_canada_business_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_de_canada_business_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_de_canada_business_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-premium-de-canada-business-prod-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-premium-de-canada-business-prod-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for www nrg - prelive1-www.nrg.com
####################
resource "aws_acm_certificate" "nrg_prelive_aem_premium_nrg_www_cert" {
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
# Create AWS Certificate Manager Certs for NRG AEM Managed prelive-WWW Public Sites - Default internal certs for testing
####################
resource "aws_acm_certificate" "nrg_aem_prelive_www" {
  domain_name       = "${local.project}-prelive.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  subject_alternative_names = formatlist("%s.${local.zone_prefix}.${local.root_domain}", local.aem_prelive_domains)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for NRG AEM Managed WWW Public Sites
####################
resource "aws_acm_certificate_validation" "nrg_aem_prelive_www" {
  certificate_arn = aws_acm_certificate.nrg_aem_prelive_www.arn

  timeouts {
    create = "5m"
  }
}
####################
# AWS ACM Certs (Prelive)
####################

resource "aws_acm_certificate" "prelive_certs" {
  for_each = local.prelive_acm_certificates

  domain_name = each.value.domain

  subject_alternative_names = try(each.value.san, null)

  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-prelive-${each.key}"
    }
  )
}

resource "aws_acm_certificate_validation" "prelive_certs" {
  for_each = aws_acm_certificate.prelive_certs

  certificate_arn = each.value.arn

  validation_record_fqdns = [
    for dvo in each.value.domain_validation_options :
    dvo.resource_record_name
  ]
}

####################
# AWS ACM Certs (Prod)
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
      Name = "${local.common_name_prefix}-prod-${each.key}"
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