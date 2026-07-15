####################
# Secrets & KMS Key to share w/ NRG Stg account for AEM Multi Brands Project
#
# Note: Each multi brand will have it's own Cloudfront cert but share the common AEM Stg Multi-brand KMS keys & policies
#
####################

####################
# Create Secret for NRG Stg - AEM MB to store external SSL certificate body for NRGProtects WWW Cert - stg-www.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgprotects_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgprotects-www-cert-body"
  description             = "NRG Stg AEM MB stg-www.nrgprotects.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgprotects-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgprotects-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Stg - AEM MB to store external SSL certificate chain for Nrgprotects WWW Cert - stg-www.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgprotects_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgprotects-www-cert-chain"
  description             = "NRG Stg AEM MB stg-www.nrgprotects.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgprotects-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgprotects-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Stg - AEM MB to store external SSL private key for Nrgprotects WWW Cert - stg-www.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgprotects_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgprotects-www-cert-private-key"
  description             = "NRG Stg AEM MB stg-www.nrgprotects.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgprotects-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgprotects-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Stg - AEM MB to store external SSL certificate body for Nrgprotects WWW Cert - stg-content.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgprotects_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgprotects-content-cert-body"
  description             = "NRG Stg AEM MB stg-content.nrgprotects.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgprotects-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgprotects-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Stg - AEM MB to store external SSL certificate chain for Nrgprotects WWW Cert - stg-content.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgprotects_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgprotects-content-cert-chain"
  description             = "NRG Stg AEM MB stg-content.nrgprotects.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgprotects-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgprotects-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Stg - AEM MB to store external SSL private key for Nrgprotects WWW Cert - stg-content.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgprotects_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgprotects-content-cert-private-key"
  description             = "NRG Stg AEM MB stg-content.nrgprotects.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgprotects-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgprotects-content-cert-private-key"
    }
  )
}

####################
# Create KMS Key (formerly CMK) for NRG Stg - AEM MB
####################
resource "aws_kms_key" "nrg_stg_aem_mb_kms_key" {
  description              = "KMS Key for encrypting SSL Certs and sharing with NRG Stg - AEM MB"
  key_usage                = local.nrg_default_kms.key_usage
  customer_master_key_spec = local.nrg_default_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_stg_aem_mb_kms_main_policy.json
  deletion_window_in_days  = local.nrg_default_kms.deletion_window_in_days
  is_enabled               = local.nrg_default_kms.is_enabled
  enable_key_rotation      = local.nrg_default_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-kms-nrg-stg-aem-mb"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kms-nrg-stg-aem-mb"
    }
  )
}

####################
# Create Secret for NRG Stg - AEM MB to store external SSL certificate body for GME WWW Cert - stg2-www.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_gme_www_ssl_cert_body"  {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-gme-www-cert-body"
  description             = "NRG Stg AEM MB stg2-www.greenmountainenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-gme-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-gme-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Stg - AEM MB to store external SSL certificate chain for GME WWW Cert - stg2-www.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_gme_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-gme-www-cert-chain"
  description             = "NRG Stg AEM MB stg2-www.greenmountainenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-gme-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-gme-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Stg - AEM MB to store external SSL private key for GME WWW Cert - stg2-www.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_gme_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-gme-www-cert-private-key"
  description             = "NRG Stg AEM MB stg2-www.greenmountainenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-gme-www-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-gme-www-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Stg - AEM MB to store external SSL certificate body for GME Content Cert - stg2-content.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_gme_content_ssl_cert_body"  {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-gme-content-cert-body"
  description             = "NRG Stg AEM MB stg2-content.greenmountainenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-gme-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-gme-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Stg - AEM MB to store external SSL certificate chain for GME Content Cert - stg2-content.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_gme_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-gme-content-cert-chain"
  description             = "NRG Stg AEM MB stg2-content.greenmountainenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-gme-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-gme-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Stg - AEM MB to store external SSL private key for GME Content Cert - stg2-content.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_gme_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-gme-content-cert-private-key"
  description             = "NRG Stg AEM MB stg2-content.greenmountainenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-gme-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-gme-content-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG stage - AEM MB to store external SSL certificate body for nrgstormcenter WWW Cert - stg1-www.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgstormcenter_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgstormcenter-www-cert-body"
  description             = "NRG stage AEM MB stg1-www.nrgstormcenter.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgstormcenter-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgstormcenter-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG stage - AEM MB to store external SSL certificate chain for nrgstormcenter WWW Cert - stg1-www.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgstormcenter_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgstormcenter-www-cert-chain"
  description             = "NRG stage AEM MB stg1-www.nrgstormcenter.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgstormcenter-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgstormcenter-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG stage - AEM MB to store external SSL private key for nrgstormcenter WWW Cert - stg1-www.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgstormcenter_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgstormcenter-www-cert-private-key"
  description             = "NRG stage AEM MB stg1-www.nrgstormcenter.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgstormcenter-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgstormcenter-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG stage - AEM MB to store external SSL certificate body for nrgstormcenter WWW Cert - stg1-content.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgstormcenter_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgstormcenter-content-cert-body"
  description             = "NRG stage AEM MB stg1-content.nrgstormcenter.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgstormcenter-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgstormcenter-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG stage - AEM MB to store external SSL certificate chain for nrgstormcenter WWW Cert - stg1-content.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgstormcenter_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgstormcenter-content-cert-chain"
  description             = "NRG stage AEM MB stg1-content.nrgstormcenter.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgstormcenter-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgstormcenter-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG stage - AEM MB to store external SSL private key for nrgstormcenter WWW Cert - stg1-content.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgstormcenter_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgstormcenter-content-cert-private-key"
  description             = "NRG stage AEM MB stg1-content.nrgstormcenter.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgstormcenter-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgstormcenter-content-cert-private-key"
    }
  )
}


####################
# Create KMS Key Alias
####################
resource "aws_kms_alias" "nrg_stg_aem_mb_kms_alias" {
  name          = "alias/${local.common_name_prefix}-kms-nrg-stg-aem-mb"
  target_key_id = aws_kms_key.nrg_stg_aem_mb_kms_key.key_id
}

####################
# Create Secret for NRG Stage - AEM MB to store external SSL certificate body for NRG Microsites
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_microsites_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-microsites-www-cert-body"
  description             = "NRG Stage AEM MB microsites (stg-www.reliantstormcenter.com) SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-microsites-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-microsites-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG stg - AEM MB to store external SSL certificate chain for microsites WWW SAN  Cert
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_microsites_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-microsites-www-cert-chain"
  description             = "NRG Stage AEM MB microsites (stg-www.reliantstormcenter.com) SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-microsites-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-microsites-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG stg - AEM MB to store external SSL private key for microsites WWW SAN Cert
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_microsites_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-microsites-www-cert-private-key"
  description             = "NRG Stage AEM MB microsites (stg-www.reliantstormcenter.com) SSL Private Key"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-microsites-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-microsites-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG stg - AEM MB to store external SSL certificate body for NRG csi 
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_csi_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-csi-www-cert-body"
  description             = "NRG stg AEM MB csi (stg-csi-mb.nrg.com) SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-csi-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-csi-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG stg - AEM MB to store external SSL certificate chain for csi WWW SAN  Cert
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_csi_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-csi-www-cert-chain"
  description             = "NRG stg AEM MB csi (stg-csi-mb.nrg.com) SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-csi-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-csi-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG stg - AEM MB to store external SSL private key for csi WWW SAN Cert
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_csi_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-csi-www-cert-private-key"
  description             = "NRG stg AEM MB csi (stg-csi-mb.nrg.com) SSL Private Key"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-csi-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-csi-cert-private-key"
    }
  )
}

############
# DPTX
############
####################
# Create Secret for NRG Stage - AEM MB to store external SSL certificate body for DPTX WWW Cert - stg-www.discountpowertx.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_dptx_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-dptx-www-cert-body"
  description             = "NRG Stage AEM MB stg-www.discountpowertx.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-dptx-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-dptx-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Stage - AEM MB to store external SSL certificate chain for DPTX WWW Cert - stg-www.discountpowertx.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_dptx_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-dptx-www-cert-chain"
  description             = "NRG Stage AEM MB stg-www.discountpowertx.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-dptx-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-dptx-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Stage - AEM MB to store external SSL private key for DPTX WWW Cert - stg-www.discountpowertx.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_dptx_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-dptx-www-cert-private-key"
  description             = "NRG Stage AEM MB stg-www.discountpowertx.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-dptx-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-dptx-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Stage - AEM MB to store external SSL certificate body for DPTX Content Cert - stg-content.discountpowertx.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_dptx_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-dptx-content-cert-body"
  description             = "NRG Stage AEM MB stg-content.discountpowertx.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-dptx-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-dptx-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Stage - AEM MB to store external SSL certificate chain for DPTX Content Cert - stg-content.discountpowertx.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_dptx_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-dptx-content-cert-chain"
  description             = "NRG Stage AEM MB stg-content.discountpowertx.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-dptx-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-dptx-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Stage - AEM MB to store external SSL private key for DPTX Content Cert - stg-content.discountpowertx.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_dptx_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-dptx-content-cert-private-key"
  description             = "NRG Stage AEM MB stg-content.discountpowertx.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-dptx-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-dptx-content-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Stage - AEM MB to store external SSL certificate body for nrgassets Cert - stg-assets-mb.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgassets_ssl_cert_body"  {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgassets-cert-body"
  description             = "NRG stage AEM MB stg-assets-mb.nrg.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30
  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgassets-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgassets-cert-body"
    }
  )
}

####################
# Create Secret for NRG Stage - AEM MB to store external SSL certificate chain for nrgassets Cert - stg-assets-mb.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgassets_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgassets-cert-chain"
  description             = "NRG Stage AEM MB stg-assets-mb.nrg.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30
  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgassets-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgassets-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Stage - AEM MB to store external SSL private key for nrgassets Cert - stg-assets-mb.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_nrgassets_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-nrgassets-cert-private-key"
  description             = "NRG Stage AEM MB stg-assets-mb.nrg.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30
  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-nrgassets-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-nrgassets-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG stage - AEM MB to store external SSL certificate body for CIRRO Content Cert - stage-content.cirroenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_cirro_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-cirro-content-cert-body"
  description             = "NRG stage AEM MB stage-content.cirroenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-cirro-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-cirro-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG stage - AEM MB to store external SSL certificate chain for CIRRO Content Cert - stage-content.cirroenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_cirro_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-cirro-content-cert-chain"
  description             = "NRG stage AEM MB stage-content.cirroenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-cirro-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-cirro-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG stage - AEM MB to store external SSL private key for CIRRO Content Cert - stage-content.cirroenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_cirro_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-cirro-content-cert-private-key"
  description             = "NRG stage AEM MB stage-content.cirroenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-cirro-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-cirro-content-cert-private-key"
    }
  )
}
####################
# Create Secret for NRG stage - AEM MB to store external SSL certificate body for XOOM Content Cert - stage-content.xoomenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_xoom_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-xoom-content-cert-body"
  description             = "NRG stage AEM MB stage-content.xoomenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-xoom-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-xoom-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG stage - AEM MB to store external SSL certificate chain for XOOM Content Cert - stage-content.xoomenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_xoom_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-xoom-content-cert-chain"
  description             = "NRG stage AEM MB stage-content.xoomenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-xoom-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-xoom-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG stage - AEM MB to store external SSL private key for XOOM Content Cert - stage-content.xoomenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_stg_aem_mb_xoom_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-stg-aem-mb-xoom-content-cert-private-key"
  description             = "NRG stage AEM MB stage-content.xoomenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_stg_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_stg_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-stg-aem-mb-xoom-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stg-aem-mb-xoom-content-cert-private-key"
    }
  )
}