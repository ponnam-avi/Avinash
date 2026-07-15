####################
# Secrets & KMS Key to share w/ NRG Sandbox account for AEM Premuim Brands Project
#
# Note: Each premium brand will have it's own Cloudfront cert but share the common AEM Sandbox Premium KMS keys & policies
#
####################

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL certificate body for Reliant WWW Cert - sandbox-www.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_reliant_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-reliant-www-cert-body"
  description             = "NRG Sandbox AEM Premium sandbox-www.reliant.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-reliant-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-reliant-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL certificate chain for Reliant WWW Cert - sandbox-www.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_reliant_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-reliant-www-cert-chain"
  description             = "NRG Sandbox AEM Premium sandbox-www.reliant.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-reliant-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-reliant-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL private key for Reliant WWW Cert - sandbox-www.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_reliant_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-reliant-www-cert-private-key"
  description             = "NRG Sandbox AEM Premium sandbox-www.reliant.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-reliant-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-reliant-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL certificate body for Reliant WWW Cert - sandbox-content.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_reliant_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-reliant-content-cert-body"
  description             = "NRG Sandbox AEM Premium sandbox-content.reliant.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-reliant-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-reliant-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL certificate chain for Reliant WWW Cert - sandbox-content.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_reliant_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-reliant-content-cert-chain"
  description             = "NRG Sandbox AEM Premium sandbox-content.reliant.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-reliant-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-reliant-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL private key for Reliant WWW Cert - sandbox-content.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_reliant_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-reliant-content-cert-private-key"
  description             = "NRG Sandbox AEM Premium sandbox-content.reliant.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-reliant-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-reliant-content-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL certificate body for DE Canada WWW Cert - sandbox-www.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_de_canada_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-de-canada-www-cert-body"
  description             = "NRG Sandbox AEM Premium sandbox-www.directenergy.ca SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-de-canada-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-de-canada-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL certificate chain for DE Canada WWW Cert - sandbox-www.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_de_canada_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-de-canada-www-cert-chain"
  description             = "NRG Sandbox AEM Premium sandbox-www.directenergy.ca SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-de-canada-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-de-canada-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL private key for DE Canada WWW Cert - sandbox-www.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_de_canada_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-de-canada-www-cert-private-key"
  description             = "NRG Sandbox AEM Premium sandbox-www.directenergy.ca SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-de-canada-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-de-canada-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL certificate body for DE Canada WWW Cert - sandbox-content.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_de_canada_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-de-canada-content-cert-body"
  description             = "NRG Sandbox AEM Premium sandbox-content.directenergy.ca SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-de-canada-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-de-canada-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL certificate chain for DE Canada WWW Cert - sandbox-content.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_de_canada_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-de-canada-content-cert-chain"
  description             = "NRG Sandbox AEM Premium sandbox-content.directenergy.ca SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-de-canada-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-de-canada-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL private key for DE Canada WWW Cert - sandbox-content.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_de_canada_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-de-canada-content-cert-private-key"
  description             = "NRG Sandbox AEM Premium sandbox-content.directenergy.ca SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-de-canada-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-de-canada-content-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL certificate body for DE Texas WWW Cert - sandbox-www.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_de_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-de-www-cert-body"
  description             = "NRG Sandbox AEM Premium sandbox-www.directenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-de-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-de-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL certificate chain for DE TEXAS WWW Cert - sandbox-www.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_de_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-de-www-cert-chain"
  description             = "NRG Sandbox AEM Premium sandbox-www.directenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-de-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-de-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL private key for DE TEXAS WWW Cert - sandbox-www.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_de_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-de-www-cert-private-key"
  description             = "NRG Sandbox AEM Premium sandbox-www.directenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-de-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-de-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL certificate body for DE TEXAS WWW Cert - sandbox-content.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_de_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-de-content-cert-body"
  description             = "NRG Sandbox AEM Premium sandbox-content.directenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-de-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-de-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL certificate chain for DE TEXAS WWW Cert - sandbox-content.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_de_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-de-content-cert-chain"
  description             = "NRG Sandbox AEM Premium sandbox-content.directenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-de-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-de-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Sandbox - AEM Premium to store external SSL private key for DE TEXAS WWW Cert - sandbox-content.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_sandbox_aem_premium_de_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-sandbox-aem-premium-de-content-cert-private-key"
  description             = "NRG Sandbox AEM Premium sandbox-content.directenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_sandbox_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_sandbox_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-sandbox-aem-premium-de-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sandbox-aem-premium-de-content-cert-private-key"
    }
  )
}

####################
# Create KMS Key (formerly CMK) for NRG Sandbox - AEM Premium
####################
resource "aws_kms_key" "nrg_sandbox_aem_premium_kms_key" {
  description              = "KMS Key for encrypting SSL Certs and sharing with NRG Sandbox - AEM Premium"
  key_usage                = local.nrg_default_kms.key_usage
  customer_master_key_spec = local.nrg_default_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_sandbox_aem_premium_kms_main_policy.json
  deletion_window_in_days  = local.nrg_default_kms.deletion_window_in_days
  is_enabled               = local.nrg_default_kms.is_enabled
  enable_key_rotation      = local.nrg_default_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-kms-nrg-sandbox-aem-premium"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kms-nrg-sandbox-aem-premium"
    }
  )
}

####################
# Create KMS Key Alias
####################
resource "aws_kms_alias" "nrg_sandbox_aem_premium_kms_alias" {
  name          = "alias/${local.common_name_prefix}-kms-nrg-sandbox-aem-premium"
  target_key_id = aws_kms_key.nrg_sandbox_aem_premium_kms_key.key_id
}
