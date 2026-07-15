####################
# Create AWS Certificate Manager records for external certs for nrgprotects www
####################
resource "aws_acm_certificate" "nrg_prod_aem_mb_nrgprotects_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_nrgprotects_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_nrgprotects_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_nrgprotects_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-nrgprotects-www-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-nrgprotects-www-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for nrgprotects content
####################
resource "aws_acm_certificate" "nrg_prod_aem_mb_nrgprotects_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_nrgprotects_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_nrgprotects_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_nrgprotects_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-nrgprotects-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-nrgprotects-content-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for nrgprotects prelive-www
####################
resource "aws_acm_certificate" "nrg_prod_aem_mb_nrgprotects_prelive_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_nrgprotects_prelive_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_nrgprotects_prelive_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_nrgprotects_prelive_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-nrgprotects-prelive-www-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-nrgprotects-prelive-www-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for nrgprotects prelive-content
####################
resource "aws_acm_certificate" "nrg_prod_aem_mb_nrgprotects_prelive_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_nrgprotects_prelive_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_nrgprotects_prelive_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_nrgprotects_prelive_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-nrgprotects-prelive-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-nrgprotects-prelive-content-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for gme prelive-www
####################
resource "aws_acm_certificate" "nrg_aem_mb_gme_prelive_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_gme_prelive_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_gme_prelive_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_gme_prelive_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-gme-prelive-www-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-gme-prelive-www-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for gme prelive-content
####################
resource "aws_acm_certificate" "nrg_aem_mb_gme_prelive_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_gme_prelive_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_gme_prelive_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_gme_prelive_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-gme-prelive-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-gme-prelive-content-cloudfront-cert"
  })
}


####################
# Create AWS Certificate Manager records for external certs for gme prod www
####################
resource "aws_acm_certificate" "nrg_aem_mb_gme_prod_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_gme_prod_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_gme_prod_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_gme_prod_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-gme-prod-www-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-gme-prod-www-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for gme prod content
####################
resource "aws_acm_certificate" "nrg_aem_mb_gme_prod_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_gme_prod_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_gme_prod_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_gme_prod_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-gme-prod-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-gme-prod-content-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for nrgstormcenter www
####################
resource "aws_acm_certificate" "nrg_prod_aem_mb_nrgstormcenter_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_nrgstormcenter_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_nrgstormcenter_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_nrgstormcenter_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-nrgstormcenter-www-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-nrgstormcenter-www-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for nrgstormcenter content
####################
resource "aws_acm_certificate" "nrg_prod_aem_mb_nrgstormcenter_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_nrgstormcenter_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_nrgstormcenter_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_nrgstormcenter_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-nrgstormcenter-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-nrgstormcenter-content-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for nrgstormcenter prelive-www
####################
resource "aws_acm_certificate" "nrg_prelive_aem_mb_nrgstormcenter_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_nrgstormcenter_prelive_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_nrgstormcenter_prelive_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_nrgstormcenter_prelive_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-nrgstormcenter-prelive-www-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-nrgstormcenter-prelive-www-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for nrgstormcenter prelive-content
####################
resource "aws_acm_certificate" "nrg_prelive_aem_mb_nrgstormcenter_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_nrgstormcenter_prelive_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_nrgstormcenter_prelive_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_nrgstormcenter_prelive_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-nrgstormcenter-prelive-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-nrgstormcenter-prelive-content-cloudfront-cert"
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
# Create AWS Certificate Manager records for external certs for CSI Workfront
####################
resource "aws_acm_certificate" "nrg_prod_aem_mb_csi_cert" {
  certificate_body  = local.external_ssl_certs.aem_csi_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_csi_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_csi_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-csi-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-csi-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for AEM Microsites
####################
resource "aws_acm_certificate" "nrg_aem_mb_prelive_www_microsites_cert" {
  certificate_body  = local.external_ssl_certs.aem_microsites_prelive_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_microsites_prelive_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_microsites_prelive_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-microsites-prelive-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-microsites-prelive-cloudfront-cert"
 })
}

####################
# Create AWS Certificate Manager records for external certs for AEM Microsites
####################
resource "aws_acm_certificate" "nrg_aem_mb_prod_www_microsites_cert" {
  certificate_body  = local.external_ssl_certs.aem_microsites_prod_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_microsites_prod_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_microsites_prod_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-microsites-prod-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-microsites-prod-cloudfront-cert"
 })
}

##################
# DPTX
###################
####################
# Create AWS Certificate Manager records for external certs for prelive DPTX www
####################
resource "aws_acm_certificate" "nrg_aem_mb_prelive_dptx_www_prelive_cert" {
  certificate_body  = local.external_ssl_certs.aem_dptx_www_prelive_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_dptx_www_prelive_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_dptx_www_prelive_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-dptx-www-cloudfront-prelive-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-dptx-www-cloudfront-prelive-cert"
  })
}
####################
# Create AWS Certificate Manager records for external certs for prelive DPTX content
####################
resource "aws_acm_certificate" "nrg_aem_mb_dptx_content_prelive_cert" {
  certificate_body  = local.external_ssl_certs.aem_dptx_content_prelive_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_dptx_content_prelive_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_dptx_content_prelive_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-dptx-content-cloudfront-prelive-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-dptx-content-cloudfront-prelive-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for Prod DPTX www
####################
resource "aws_acm_certificate" "nrg_aem_mb_dptx_www_prod_cert" {
  certificate_body  = local.external_ssl_certs.aem_dptx_www_prod_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_dptx_www_prod_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_dptx_www_prod_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-dptx-www-cloudfront-prod-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-dptx-www-cloudfront-prod-cert"
  })
}
####################
# Create AWS Certificate Manager records for external certs for prod DPTX content
####################
resource "aws_acm_certificate" "nrg_aem_mb_dptx_content_prod_cert" {
  certificate_body  = local.external_ssl_certs.aem_dptx_content_prod_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_dptx_content_prod_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_dptx_content_prod_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-dptx-content-cloudfront-prod-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-dptx-content-cloudfront-prod-cert"
  })
}

##################
# NRG ASSETS
###################
####################
# Create AWS Certificate Manager records for external certs for prelive NRG Assets
####################
resource "aws_acm_certificate" "nrg_aem_mb_nrgassets_prelive_cert" {
  certificate_body  = local.external_ssl_certs.aem_nrgassets_prelive_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_nrgassets_prelive_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_nrgassets_prelive_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-nrgassets-cloudfront-prelive-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-nrgassets-cloudfront-prelive-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for prelive Cirro content
####################
resource "aws_acm_certificate" "nrg_aem_mb_cirro_content_prelive_cert" {
  certificate_body  = local.external_ssl_certs.aem_cirro_content_prelive_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_cirro_content_prelive_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_cirro_content_prelive_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-cirro-content-cloudfront-prelive-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-cirro-content-cloudfront-prelive-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for Prod Cirro content
####################
resource "aws_acm_certificate" "nrg_aem_mb_cirro_content_prod_cert" {
  certificate_body  = local.external_ssl_certs.aem_cirro_content_prod_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_cirro_content_prod_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_cirro_content_prod_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-cirro-content-cloudfront-prod-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-cirro-content-cloudfront-prod-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for Prod Xoom content
####################
resource "aws_acm_certificate" "nrg_aem_mb_xoom_content_prod_cert" {
  certificate_body  = local.external_ssl_certs.aem_xoom_content_prod_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_xoom_content_prod_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_xoom_content_prod_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-xoom-content-cloudfront-prod-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-xoom-content-cloudfront-prod-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for Prelive Xoom content
####################
resource "aws_acm_certificate" "nrg_aem_mb_xoom_content_prelive_cert" {
  certificate_body  = local.external_ssl_certs.aem_xoom_content_prelive_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_xoom_content_prelive_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_xoom_content_prelive_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-xoom-content-cloudfront-prelive-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-xoom-content-cloudfront-prelive-cert"
  })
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