####################
# Secrets & KMS Key to share w/ NRG Dev account for AEM Multi Brands Project
#
# Note: Each multi brand will have it's own Cloudfront cert but share the common AEM Dev Multi-brand KMS keys & policies
#
####################

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate body for NRGProtects WWW Cert - dev-www.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgprotects_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgprotects-www-cert-body"
  description             = "NRG Dev AEM MB dev-www.nrgprotects.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgprotects-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgprotects-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate chain for Nrgprotects WWW Cert - dev-www.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgprotects_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgprotects-www-cert-chain"
  description             = "NRG Dev AEM MB dev-www.nrgprotects.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgprotects-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgprotects-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL private key for Nrgprotects WWW Cert - dev-www.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgprotects_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgprotects-www-cert-private-key"
  description             = "NRG Dev AEM MB dev-www.nrgprotects.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgprotects-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgprotects-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate body for GME WWW Cert - dev2-www.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_gme_www_ssl_cert_body"  {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-gme-www-cert-body"
  description             = "NRG Dev AEM MB dev2-www.greenmountainenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-gme-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-gme-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate chain for GME WWW Cert - dev2-www.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_gme_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-gme-www-cert-chain"
  description             = "NRG Dev AEM MB dev2-www.greenmountainenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-gme-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-gme-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL private key for GME WWW Cert - dev2-www.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_gme_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-gme-www-cert-private-key"
  description             = "NRG Dev AEM MB dev2-www.greenmountainenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-gme-www-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-gme-www-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate body for GME Content Cert - dev2-content.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_gme_content_ssl_cert_body"  {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-gme-content-cert-body"
  description             = "NRG Dev AEM MB dev2-content.greenmountainenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-gme-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-gme-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate chain for GME Content Cert - dev2-content.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_gme_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-gme-content-cert-chain"
  description             = "NRG Dev AEM MB dev2-content.greenmountainenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-gme-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-gme-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL private key for GME Content Cert - dev2-content.greenmountainenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_gme_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-gme-content-cert-private-key"
  description             = "NRG Dev AEM MB dev2-content.greenmountainenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-gme-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-gme-content-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate body for Nrgprotects WWW Cert - dev-content.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgprotects_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgprotects-content-cert-body"
  description             = "NRG Dev AEM MB dev-content.nrgprotects.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgprotects-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgprotects-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate chain for Nrgprotects WWW Cert - dev-content.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgprotects_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgprotects-content-cert-chain"
  description             = "NRG Dev AEM MB dev-content.nrgprotects.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgprotects-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgprotects-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL private key for Nrgprotects WWW Cert - dev-content.nrgprotects.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgprotects_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgprotects-content-cert-private-key"
  description             = "NRG Dev AEM MB dev-content.nrgprotects.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgprotects-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgprotects-content-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate body for nrgstormcenter WWW Cert - dev1-www.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgstormcenter_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgstormcenter-www-cert-body"
  description             = "NRG Dev AEM MB dev1-www.nrgstormcenter.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgstormcenter-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgstormcenter-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate chain for nrgstormcenter WWW Cert - dev1-www.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgstormcenter_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgstormcenter-www-cert-chain"
  description             = "NRG Dev AEM MB dev1-www.nrgstormcenter.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgstormcenter-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgstormcenter-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL private key for nrgstormcenter WWW Cert - dev1-www.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgstormcenter_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgstormcenter-www-cert-private-key"
  description             = "NRG Dev AEM MB dev1-www.nrgstormcenter.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgstormcenter-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgstormcenter-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate body for nrgstormcenter WWW Cert - dev1-content.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgstormcenter_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgstormcenter-content-cert-body"
  description             = "NRG Dev AEM MB dev1-content.nrgstormcenter.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgstormcenter-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgstormcenter-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate chain for nrgstormcenter WWW Cert - dev1-content.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgstormcenter_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgstormcenter-content-cert-chain"
  description             = "NRG Dev AEM MB dev1-content.nrgstormcenter.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgstormcenter-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgstormcenter-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL private key for nrgstormcenter WWW Cert - dev1-content.nrgstormcenter.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgstormcenter_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgstormcenter-content-cert-private-key"
  description             = "NRG Dev AEM MB dev1-content.nrgstormcenter.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgstormcenter-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgstormcenter-content-cert-private-key"
    }
  )
}

####################
# Create KMS Key (formerly CMK) for NRG Dev - AEM MB
####################
resource "aws_kms_key" "nrg_dev_aem_mb_kms_key" {
  description              = "KMS Key for encrypting SSL Certs and sharing with NRG Dev - AEM MB"
  key_usage                = local.nrg_default_kms.key_usage
  customer_master_key_spec = local.nrg_default_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_dev_aem_mb_kms_main_policy.json
  deletion_window_in_days  = local.nrg_default_kms.deletion_window_in_days
  is_enabled               = local.nrg_default_kms.is_enabled
  enable_key_rotation      = local.nrg_default_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-kms-nrg-dev-aem-mb"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kms-nrg-dev-aem-mb"
    }
  )
}

####################
# Create KMS Key Alias
####################
resource "aws_kms_alias" "nrg_dev_aem_mb_kms_alias" {
  name          = "alias/${local.common_name_prefix}-kms-nrg-dev-aem-mb"
  target_key_id = aws_kms_key.nrg_dev_aem_mb_kms_key.key_id
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate body for NRG Microsites 
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_microsites_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-microsites-www-cert-body"
  description             = "NRG Dev AEM MB microsites (dev-www.reliantstormcenter.com) SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-microsites-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-microsites-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate chain for microsites WWW SAN  Cert
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_microsites_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-microsites-www-cert-chain"
  description             = "NRG Dev AEM MB microsites (dev-www.reliantstormcenter.com) SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-microsites-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-microsites-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL private key for microsites WWW SAN Cert
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_microsites_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-microsites-www-cert-private-key"
  description             = "NRG Dev AEM MB microsites (dev-www.reliantstormcenter.com) SSL Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-microsites-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-microsites-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate body for NRG csi 
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_csi_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-csi-www-cert-body"
  description             = "NRG Dev AEM MB csi (dev-csi-mb.nrg.com) SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-csi-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-csi-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate chain for csi WWW SAN  Cert
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_csi_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-csi-www-cert-chain"
  description             = "NRG Dev AEM MB csi (dev-csi-mb.nrg.com) SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-csi-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-csi-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL private key for csi WWW SAN Cert
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_csi_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-csi-www-cert-private-key"
  description             = "NRG Dev AEM MB csi (dev-csi-mb.nrg.com) SSL Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-csi-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-csi-cert-private-key"
    }
  )
}

############
# DPTX
############
####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate body for DPTX WWW Cert - dev-www.discountpowertx.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_dptx_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-dptx-www-cert-body"
  description             = "NRG Dev AEM MB dev-www.discountpowertx.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-dptx-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-dptx-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate chain for DPTX WWW Cert - dev-www.discountpowertx.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_dptx_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-dptx-www-cert-chain"
  description             = "NRG Dev AEM MB dev-www.discountpowertx.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-dptx-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-dptx-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL private key for DPTX WWW Cert - dev-www.discountpowertx.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_dptx_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-dptx-www-cert-private-key"
  description             = "NRG Dev AEM MB dev-www.discountpowertx.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-dptx-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-dptx-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate body for DPTX Content Cert - dev-content.discountpowertx.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_dptx_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-dptx-content-cert-body"
  description             = "NRG Dev AEM MB dev-content.discountpowertx.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-dptx-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-dptx-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate chain for DPTX Content Cert - dev-content.discountpowertx.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_dptx_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-dptx-content-cert-chain"
  description             = "NRG Dev AEM MB dev-content.discountpowertx.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-dptx-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-dptx-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL private key for DPTX Content Cert - dev-content.discountpowertx.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_dptx_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-dptx-content-cert-private-key"
  description             = "NRG Dev AEM MB dev-content.discountpowertx.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-dptx-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-dptx-content-cert-private-key"
    }
  )
}
####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate body for nrgassets Cert - dev-assets-mb.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgassets_ssl_cert_body"  {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgassets-cert-body"
  description             = "NRG Dev AEM MB dev-assets-mb.nrg.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgassets-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgassets-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate chain for nrgassets Cert - dev-assets-mb.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgassets_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgassets-cert-chain"
  description             = "NRG Dev AEM MB dev-assets-mb.nrg.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgassets-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgassets-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL private key for nrgassets Cert - dev-assets-mb.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_nrgassets_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-nrgassets-cert-private-key"
  description             = "NRG Dev AEM MB dev-assets-mb.nrg.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-nrgassets-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-nrgassets-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate body for CIRRO Content Cert - dev-content.cirroenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_cirro_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-cirro-content-cert-body"
  description             = "NRG Dev AEM MB dev-content.cirroenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-cirro-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-cirro-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate chain for CIRRO Content Cert - dev-content.cirroenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_cirro_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-cirro-content-cert-chain"
  description             = "NRG Dev AEM MB dev-content.cirroenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-cirro-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-cirro-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL private key for CIRRO Content Cert - dev-content.cirroenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_cirro_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-cirro-content-cert-private-key"
  description             = "NRG Dev AEM MB dev-content.cirroenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-cirro-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-cirro-content-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate body for XOOM Content Cert - dev-content.xoomenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_xoom_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-xoom-content-cert-body"
  description             = "NRG Dev AEM MB dev-content.xoomenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30
  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-xoom-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-xoom-content-cert-body"
    }
  )
}
####################
# Create Secret for NRG Dev - AEM MB to store external SSL certificate chain for XOOM Content Cert - dev-content.xoomenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_xoom_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-xoom-content-cert-chain"
  description             = "NRG Dev AEM MB dev-content.xoomenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30
  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-xoom-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-xoom-content-cert-chain"
    }
  )
}
####################
# Create Secret for NRG Dev - AEM MB to store external SSL private key for XOOM Content Cert - dev-content.xoomenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_mb_xoom_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-mb-xoom-content-cert-private-key"
  description             = "NRG Dev AEM MB dev-content.xoomenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_mb_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_mb_secret_policy.json
  recovery_window_in_days = 30
  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-mb-xoom-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-mb-xoom-content-cert-private-key"
    }
  )
}
