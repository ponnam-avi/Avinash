####################
# Secrets & KMS Key to share w/ NRG Sandbox account for AEM Multi Brands Project
#
# Note: Each multi brand will have it's own Cloudfront cert but share the common AEM Sandbox Multi-brand KMS keys & policies
#
####################

####################
# Create Secret for NRG Sandbox - AEM MB to store external SSL certificate body for NRGProtects WWW Cert - sb-www.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_nrgprotects_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-nrgprotects-www-cert-body"
  description             = "NRG Sandbox AEM MB sb-www.nrgprotects.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgprotects-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgprotects-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM MB to store external SSL certificate chain for Nrgprotects WWW Cert - sb-www.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_nrgprotects_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-nrgprotects-www-cert-chain"
  description             = "NRG Sandbox AEM MB sb-www.nrgprotects.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgprotects-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgprotects-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM MB to store external SSL private key for Nrgprotects WWW Cert - sb-www.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_nrgprotects_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-nrgprotects-www-cert-private-key"
  description             = "NRG Sandbox AEM MB sb-www.nrgprotects.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgprotects-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgprotects-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM MB to store external SSL certificate body for Nrgprotects WWW Cert - sb-content.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_nrgprotects_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-nrgprotects-content-cert-body"
  description             = "NRG Sandbox AEM MB sb-content.nrgprotects.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgprotects-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgprotects-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM MB to store external SSL certificate chain for Nrgprotects WWW Cert - sb-content.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_nrgprotects_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-nrgprotects-content-cert-chain"
  description             = "NRG Sandbox AEM MB sb-content.nrgprotects.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgprotects-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgprotects-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM MB to store external SSL private key for Nrgprotects WWW Cert - sb-content.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_nrgprotects_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-nrgprotects-content-cert-private-key"
  description             = "NRG Sandbox AEM MB sb-content.nrgprotects.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgprotects-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgprotects-content-cert-private-key"
    }
  )
}

####################
# Create KMS Key (formerly CMK) for NRG Sandbox - AEM MB
####################
resource "aws_kms_key" "nrg_sandbox_aem_mb_kms_key" {
  description              = "KMS Key for encrypting SSL Certs and sharing with NRG Sandbox - AEM MB"
  key_usage                = local.nrg_default_kms.key_usage
  customer_master_key_spec = local.nrg_default_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_sandbox_aem_mb_kms_main_policy.json
  deletion_window_in_days  = local.nrg_default_kms.deletion_window_in_days
  is_enabled               = local.nrg_default_kms.is_enabled
  enable_key_rotation      = local.nrg_default_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-kms-nrg-sandbox-aem-mb"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kms-nrg-sandbox-aem-mb"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM MB to store external SSL certificate body for GME WWW Cert - sb-www.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_gme_www_ssl_cert_body"  {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-gme-www-cert-body"
  description             = "NRG Sandbox AEM MB sb-www.greenmountainenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-gme-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-gme-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM MB to store external SSL certificate chain for GME WWW Cert - sb-www.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_gme_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-gme-www-cert-chain"
  description             = "NRG Sandbox AEM MB sb-www.greenmountainenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-gme-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-gme-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM MB to store external SSL private key for GME WWW Cert - sb-www.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_gme_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-gme-www-cert-private-key"
  description             = "NRG Sandbox AEM MB sb-www.greenmountainenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-gme-www-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-gme-www-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM MB to store external SSL certificate body for GME Content Cert - sb-content.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_gme_content_ssl_cert_body"  {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-gme-content-cert-body"
  description             = "NRG Sandbox AEM MB sb-content.greenmountainenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-gme-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-gme-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM MB to store external SSL certificate chain for GME Content Cert - sb-content.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_gme_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-gme-content-cert-chain"
  description             = "NRG Sandbox AEM MB sb-content.greenmountainenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-gme-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-gme-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM MB to store external SSL private key for GME Content Cert - sb-content.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_gme_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-gme-content-cert-private-key"
  description             = "NRG Sandbox AEM MB sb-content.greenmountainenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-gme-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-gme-content-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG sandbox - AEM MB to store external SSL certificate body for nrgstormcenter WWW Cert - sb-www.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_nrgstormcenter_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-nrgstormcenter-www-cert-body"
  description             = "NRG sandbox AEM MB sb-www.nrgstormcenter.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgstormcenter-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgstormcenter-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG sandbox - AEM MB to store external SSL certificate chain for nrgstormcenter WWW Cert - sb-www.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_nrgstormcenter_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-nrgstormcenter-www-cert-chain"
  description             = "NRG sandbox AEM MB sb-www.nrgstormcenter.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgstormcenter-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgstormcenter-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG sandbox - AEM MB to store external SSL private key for nrgstormcenter WWW Cert - sb-www.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_nrgstormcenter_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-nrgstormcenter-www-cert-private-key"
  description             = "NRG sandbox AEM MB sb-www.nrgstormcenter.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgstormcenter-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgstormcenter-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG sandbox - AEM MB to store external SSL certificate body for nrgstormcenter WWW Cert - sb-content.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_nrgstormcenter_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-nrgstormcenter-content-cert-body"
  description             = "NRG stage AEM MB sb-content.nrgstormcenter.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgstormcenter-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgstormcenter-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG sandbox - AEM MB to store external SSL certificate chain for nrgstormcenter WWW Cert - sb-content.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_nrgstormcenter_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-nrgstormcenter-content-cert-chain"
  description             = "NRG sandbox AEM MB sb-content.nrgstormcenter.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgstormcenter-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgstormcenter-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG sandbox - AEM MB to store external SSL private key for nrgstormcenter WWW Cert - sb-content.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_nrgstormcenter_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-nrgstormcenter-content-cert-private-key"
  description             = "NRG sandbox AEM MB sb-content.nrgstormcenter.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgstormcenter-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-nrgstormcenter-content-cert-private-key"
    }
  )
}


####################
# Create KMS Key Alias
####################
resource "aws_kms_alias" "nrg_sandbox_aem_mb_kms_alias" {
  name          = "alias/${local.common_name_prefix}-kms-nrg-sandbox-aem-mb"
  target_key_id = aws_kms_key.nrg_sandbox_aem_mb_kms_key.key_id
}

####################
# Create Secret for NRG Sandbox - AEM MB to store external SSL certificate body for NRG Microsites
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_microsites_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-microsites-www-cert-body"
  description             = "NRG Sandbox AEM MB microsites (sb-www.reliantstormcenter.com) SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-microsites-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-microsites-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG sandbox - AEM MB to store external SSL certificate chain for microsites WWW SAN  Cert
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_microsites_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-microsites-www-cert-chain"
  description             = "NRG Sandbox AEM MB microsites (sb-www.reliantstormcenter.com) SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-microsites-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-microsites-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG sandbox - AEM MB to store external SSL private key for microsites WWW SAN Cert
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_mb_microsites_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-mb-microsites-www-cert-private-key"
  description             = "NRG Sandbox AEM MB microsites (sb-www.reliantstormcenter.com) SSL Private Key"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-mb-microsites-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-mb-microsites-cert-private-key"
    }
  )
}

