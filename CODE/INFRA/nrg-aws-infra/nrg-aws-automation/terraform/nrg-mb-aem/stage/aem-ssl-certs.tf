####################
# Create AWS Certificate Manager records for external certs for nrgprotects www
####################
resource "aws_acm_certificate" "nrg_stage_aem_mb_nrgprotects_www_cert" {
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
resource "aws_acm_certificate" "nrg_stage_aem_mb_nrgprotects_content_cert" {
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
# Create AWS Certificate Manager records for external certs for nrgprotects content
####################
resource "aws_acm_certificate" "nrg_stage_aem_mb_csi_cert" {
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
# Create AWS Certificate Manager records for external certs for nrgstormcenter www
####################
resource "aws_acm_certificate" "nrg_stage_aem_mb_nrgstormcenter_www_cert" {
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
resource "aws_acm_certificate" "nrg_stage_aem_mb_nrgstormcenter_content_cert" {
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
# Create AWS Certificate Manager records for external certs for gme www
####################
resource "aws_acm_certificate" "nrg_aem_mb_gme_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_gme_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_gme_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_gme_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-gme-www-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-gme-www-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for gme content
####################
resource "aws_acm_certificate" "nrg_aem_mb_gme_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_gme_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_gme_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_gme_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-gme-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-gme-content-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for AEM Microsites
####################
resource "aws_acm_certificate" "nrg_aem_mb_microsites_cert" {
  certificate_body  = local.external_ssl_certs.aem_microsites_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_microsites_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_microsites_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-microsites-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-microsites-cloudfront-cert"
 })
}
###################
# DPTX
###################

####################
# Create AWS Certificate Manager records for external certs for DPTX www
####################
resource "aws_acm_certificate" "nrg_aem_mb_dptx_www_cert" {
  certificate_body  = local.external_ssl_certs.aem_dptx_www_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_dptx_www_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_dptx_www_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-dptx-www-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-dptx-www-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for DPTX content
####################
resource "aws_acm_certificate" "nrg_aem_mb_dptx_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_dptx_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_dptx_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_dptx_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-dptx-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-dptx-content-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for NRG Assets
####################
resource "aws_acm_certificate" "nrg_aem_mb_nrgassets_cert" {
  certificate_body  = local.external_ssl_certs.aem_nrgassets_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_nrgassets_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_nrgassets_cert.private_key
  lifecycle {
    create_before_destroy = true
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-nrgassets-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-nrgassets-cloudfront-cert"
  })
}

####################
# Create AWS Certificate Manager records for external certs for Cirro content
####################
resource "aws_acm_certificate" "nrg_aem_mb_cirro_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_cirro_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_cirro_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_cirro_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-cirro-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-cirro-content-cloudfront-cert"
  })
}
####################
# Create AWS Certificate Manager records for external certs for Xoom content
####################
resource "aws_acm_certificate" "nrg_aem_mb_xoom_content_cert" {
  certificate_body  = local.external_ssl_certs.aem_xoom_content_cert.certificate_body
  certificate_chain = local.external_ssl_certs.aem_xoom_content_cert.certificate_chain
  private_key       = local.external_ssl_certs.aem_xoom_content_cert.private_key

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mb-xoom-content-cloudfront-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mb-xoom-content-cloudfront-cert"
  })  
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