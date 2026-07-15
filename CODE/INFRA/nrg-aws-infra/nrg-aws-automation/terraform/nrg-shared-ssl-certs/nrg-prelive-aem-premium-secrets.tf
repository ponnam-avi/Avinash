####################
# Secrets & KMS Key to share w/ NRG Prelive account for AEM Premuim Brands Project
#
# Note: Each premium brand will have it's own Cloudfront cert but share the common AEM Prelive Premium KMS keys & policies
#
####################

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate body for Reliant WWW Cert - prelive-www.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_reliant_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-reliant-www-cert-body"
  description             = "NRG Prelive AEM Premium prelive-www.reliant.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-reliant-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-reliant-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate chain for Reliant WWW Cert - prelive-www.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_reliant_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-reliant-www-cert-chain"
  description             = "NRG Prelive AEM Premium prelive-www.reliant.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-reliant-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-reliant-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL private key for Reliant WWW Cert - prelive-www.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_reliant_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-reliant-www-cert-private-key"
  description             = "NRG Prelive AEM Premium prelive-www.reliant.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-reliant-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-reliant-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate body for Reliant WWW Cert - prelive-content.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_reliant_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-reliant-content-cert-body"
  description             = "NRG Prelive AEM Premium prelive-content.reliant.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-reliant-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-reliant-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate chain for Reliant WWW Cert - prelive-content.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_reliant_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-reliant-content-cert-chain"
  description             = "NRG Prelive AEM Premium prelive-content.reliant.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-reliant-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-reliant-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL private key for Reliant WWW Cert - prelive-content.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_reliant_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-reliant-content-cert-private-key"
  description             = "NRG Prelive AEM Premium prelive-content.reliant.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-reliant-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-reliant-content-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate body for DE Canada WWW Cert - prelive-www.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_canada_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-canada-www-cert-body"
  description             = "NRG Prelive AEM Premium prelive-www.directenergy.ca SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate chain for DE Canada WWW Cert - prelive-www.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_canada_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-canada-www-cert-chain"
  description             = "NRG Prelive AEM Premium prelive-www.directenergy.ca SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL private key for DE Canada WWW Cert - prelive-www.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_canada_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-canada-www-cert-private-key"
  description             = "NRG Prelive AEM Premium prelive-www.directenergy.ca SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate body for DE Canada WWW Cert - prelive-content.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_canada_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-canada-content-cert-body"
  description             = "NRG Prelive AEM Premium prelive-content.directenergy.ca SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate chain for DE Canada WWW Cert - prelive-content.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_canada_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-canada-content-cert-chain"
  description             = "NRG Prelive AEM Premium prelive-content.directenergy.ca SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL private key for DE Canada WWW Cert - prelive-content.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_canada_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-canada-content-cert-private-key"
  description             = "NRG Prelive AEM Premium prelive-content.directenergy.ca SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-content-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate body for DE Texas WWW Cert - prelive-www.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-www-cert-body"
  description             = "NRG prelive AEM Premium prelive-www.directenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate chain for DE TEXAS WWW Cert - prelive-www.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-www-cert-chain"
  description             = "NRG Prelive AEM Premium prelive-www.directenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL private key for DE TEXAS WWW Cert - prelive-www.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-www-cert-private-key"
  description             = "NRG Prelive AEM Premium prelive-www.directenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate body for DE TEXAS WWW Cert - prelive-content.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-content-cert-body"
  description             = "NRG Prelive AEM Premium prelive-content.directenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate chain for DE TEXAS WWW Cert - prelive-content.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-content-cert-chain"
  description             = "NRG Prelive AEM Premium prelive-content.directenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL private key for DE TEXAS WWW Cert - prelive-content.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-content-cert-private-key"
  description             = "NRG Prelive AEM Premium prelive-content.directenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-content-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate body for nrgassets Cert - prelive-assets.nrg.com
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_nrgassets_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-nrgassets-cert-body"
  description             = "NRG prelive AEM Premium prelive-assets.nrg.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-nrgassets-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-nrgassets-cert-body"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate chain for nrgassets Cert - prelive-assets.nrg.com
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_nrgassets_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-nrgassets-cert-chain"
  description             = "NRG Prelive AEM Premium prelive-assets.nrg.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-nrgassets-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-nrgassets-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL private key for nrgassets Cert - prelive-assets.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_nrgassets_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-nrgassets-cert-private-key"
  description             = "NRG Prelive AEM Premium prelive-assets.nrg.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-nrgassets-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-nrgassets-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate Private Key for DE Canada Business Cert Private Key- prelive1-business.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_canada_business_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-canada-business-ssl-cert-private-key"
  description             = "NRG PreLive AEM premium prelive1-business.directenergy.ca SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-business-ssl-cert-private_key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-business-ssl-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate Body for DE Canada Business Cert Private Key- prelive1-business.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_canada_business_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-canada-business-ssl-cert-body"
  description             = "NRG PreLive AEM premium prelive1-business.directenergy.ca SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-business-ssl-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-business-ssl-cert-body"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate Chain for DE Canada Business Cert Private Key- prelive1-business.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_de_canada_business_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-de-canada-business-ssl-cert-chain"
  description             = "NRG PreLive AEM premium prelive1-business.directenergy.ca SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-business-ssl-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-de-canada-business-ssl-cert-chain"
    }
  )
}

####################
# Create Secret for NRG prelive - AEM Premium to store external SSL certificate body for NRG WWW Cert - stg1-www.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_nrg_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-nrg-www-cert-body"
  description             = "NRG Prelive AEM Premium prelive1-www.nrg.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-nrg-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-stage-aem-premium-nrg-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL certificate chain for NRG WWW Cert - prelive1-www.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_nrg_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-nrg-www-cert-chain"
  description             = "NRG Prelive AEM Premium prelive1-www.nrg.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-nrg-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-nrg-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Prelive - AEM Premium to store external SSL private key for NRG WWW Cert - prelive1-www.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_prelive_aem_premium_nrg_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-prelive-aem-premium-nrg-www-cert-private-key"
  description             = "NRG Prelive AEM Premium prelive1-www.nrg.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_prelive_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_prelive_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-prelive-aem-premium-nrg-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-prelive-aem-premium-nrg-cert-private-key"
    }
  )
}


####################
# Create KMS Key (formerly CMK) for NRG Prelive - AEM Premium
####################
resource "aws_kms_key" "nrg_prelive_aem_premium_kms_key" {
  description              = "KMS Key for encrypting SSL Certs and sharing with NRG Prelive - AEM Premium"
  key_usage                = local.nrg_default_kms.key_usage
  customer_master_key_spec = local.nrg_default_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_prelive_aem_premium_kms_main_policy.json
  deletion_window_in_days  = local.nrg_default_kms.deletion_window_in_days
  is_enabled               = local.nrg_default_kms.is_enabled
  enable_key_rotation      = local.nrg_default_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-kms-nrg-prelive-aem-premium"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kms-nrg-prelive-aem-premium"
    }
  )
}

####################
# Create KMS Key Alias
####################
resource "aws_kms_alias" "nrg_prelive_aem_premium_kms_alias" {
  name          = "alias/${local.common_name_prefix}-kms-nrg-prelive-aem-premium"
  target_key_id = aws_kms_key.nrg_prelive_aem_premium_kms_key.key_id
}
