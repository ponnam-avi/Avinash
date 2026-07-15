####################
# Secrets & KMS Key to share w/ NRG Dev account for AEM Premuim Brands Project
#
# Note: Each premium brand will have it's own Cloudfront cert but share the common AEM Dev Premium KMS keys & policies
#
####################

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate body for Reliant WWW Cert - dev-www.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_reliant_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-reliant-www-cert-body"
  description             = "NRG Dev AEM Premium dev-www.reliant.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-reliant-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-reliant-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate chain for Reliant WWW Cert - dev-www.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_reliant_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-reliant-www-cert-chain"
  description             = "NRG Dev AEM Premium dev-www.reliant.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-reliant-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-reliant-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL private key for Reliant WWW Cert - dev-www.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_reliant_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-reliant-www-cert-private-key"
  description             = "NRG Dev AEM Premium dev-www.reliant.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-reliant-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-reliant-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate body for Reliant WWW Cert - dev-content.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_reliant_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-reliant-content-cert-body"
  description             = "NRG Dev AEM Premium dev-content.reliant.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-reliant-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-reliant-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate chain for Reliant WWW Cert - dev-content.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_reliant_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-reliant-content-cert-chain"
  description             = "NRG Dev AEM Premium dev-content.reliant.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-reliant-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-reliant-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL private key for Reliant WWW Cert - dev-content.reliant.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_reliant_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-reliant-content-cert-private-key"
  description             = "NRG Dev AEM Premium dev-content.reliant.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-reliant-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-reliant-content-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate body for DE Canada WWW Cert - dev-www.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_canada_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-canada-www-cert-body"
  description             = "NRG Dev AEM Premium dev-www.directenergy.ca SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate chain for DE Canada WWW Cert - dev-www.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_canada_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-canada-www-cert-chain"
  description             = "NRG Dev AEM Premium dev-www.directenergy.ca SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL private key for DE Canada WWW Cert - dev-www.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_canada_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-canada-www-cert-private-key"
  description             = "NRG Dev AEM Premium dev-www.directenergy.ca SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate body for DE Canada WWW Cert - dev-content.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_canada_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-canada-content-cert-body"
  description             = "NRG Dev AEM Premium dev-content.directenergy.ca SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate chain for DE Canada WWW Cert - dev-content.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_canada_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-canada-content-cert-chain"
  description             = "NRG Dev AEM Premium dev-content.directenergy.ca SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL private key for DE Canada WWW Cert - dev-content.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_canada_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-canada-content-cert-private-key"
  description             = "NRG Dev AEM Premium dev-content.directenergy.ca SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-content-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate body for DE Texas WWW Cert - dev-www.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-www-cert-body"
  description             = "NRG Dev AEM Premium dev-www.directenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-www-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate chain for DE TEXAS WWW Cert - dev-www.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-www-cert-chain"
  description             = "NRG Dev AEM Premium dev-www.directenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL private key for DE TEXAS WWW Cert - dev-www.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-www-cert-private-key"
  description             = "NRG Dev AEM Premium dev-www.directenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate body for DE TEXAS WWW Cert - dev-content.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_content_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-content-cert-body"
  description             = "NRG Dev AEM Premium dev-content.directenergy.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-content-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-content-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate chain for DE TEXAS WWW Cert - dev-content.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_content_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-content-cert-chain"
  description             = "NRG Dev AEM Premium dev-content.directenergy.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-content-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-content-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL private key for DE TEXAS WWW Cert - dev-content.directenergy.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_content_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-content-cert-private-key"
  description             = "NRG Dev AEM Premium dev-content.directenergy.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-content-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-content-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate body for AEM CSI WWW Cert - dev-csi-pb.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_csi_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-csi-cert-body"
  description             = "NRG Dev AEM Premium dev-csi-pb.nrg.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-csi-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-csi-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate chain for AEM CSI WWW Cert - dev-csi-pb.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_csi_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-csi-cert-chain"
  description             = "NRG Dev AEM Premium dev-csi-pb.nrg.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-csi-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-csi-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL private key for AEM CSI WWW Cert - dev-csi-pb.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_csi_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-csi-cert-private-key"
  description             = "NRG Dev AEM Premium dev-csi-pb.nrg.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-csi-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-csi-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate body for Nrg Assets Cert - dev-assets.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_nrgassets_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-nrgassets-cert-body"
  description             = "NRG Dev AEM Premium dev-assets.nrg.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-nrgassets-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-nrgassets-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate chain for Nrg Assets Cert - dev-assets.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_nrgassets_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-nrgassets-cert-chain"
  description             = "NRG Dev AEM Premium dev-assets.nrg.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-nrgassets-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-nrgassets-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL private key for Nrg Assets Cert - dev-assets.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_nrgassets_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-nrgassets-cert-private-key"
  description             = "NRG Dev AEM Premium dev-assets.nrg.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-nrgassets-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-nrgassets-cert-private-key"
    }
  )
}



####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate Private Key for DE Canada Business Cert Private Key- dev1-business.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_canada_business_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-canada-business-ssl-cert-private-key"
  description             = "NRG Dev AEM premium dev1-business.directenergy.ca SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-business-ssl-cert-private_key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-business-ssl-cert-private-key"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate Body for DE Canada Business Cert Private Key- dev1-business.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_canada_business_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-canada-business-ssl-cert-body"
  description             = "NRG Dev AEM premium dev1-business.directenergy.ca SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-business-ssl-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-ca-business-ssl-cert-body"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate Chain for DE Canada Business Cert Private Key- dev1-business.directenergy.ca
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_de_canada_business_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-de-canada-business-ssl-cert-chain"
  description             = "NRG Dev AEM premium dev1-business.directenergy.ca SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-business-ssl-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-de-canada-business-ssl-cert-chain"
    }
  )
}

######################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate body for NRG WWW Cert - dev1-www.nrg.com
######################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_nrg_www_ssl_cert_body" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-nrg-www-cert-body"
  description             = "NRG Dev AEM Premium dev1-www.nrg.com SSL Certificate Body"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-nrg-www-cert-body"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-nrg-www-cert-body"
    }
  )
}

######################
# Create Secret for NRG Dev - AEM Premium to store external SSL certificate chain for NRG WWW Cert - dev1-www.nrg.com
######################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_nrg_www_ssl_cert_chain" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-nrg-www-cert-chain"
  description             = "NRG Dev AEM Premium dev1-www.nrg.com SSL Certificate Chain"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-nrg-www-cert-chain"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-nrg-www-cert-chain"
    }
  )
}

####################
# Create Secret for NRG Dev - AEM Premium to store external SSL private key for NRG WWW Cert - dev1-www.nrg.com
####################
resource "aws_secretsmanager_secret" "nrg_dev_aem_premium_nrg_www_ssl_cert_private_key" {
  name                    = "${local.company}-${local.brand}-${local.project}-nrg-dev-aem-premium-nrg-www-cert-private-key"
  description             = "NRG Dev AEM Premium dev1-www.nrg.com SSL Certificate Private Key"
  kms_key_id              = aws_kms_key.nrg_dev_aem_premium_kms_key.arn
  policy                  = data.aws_iam_policy_document.nrg_dev_aem_premium_secret_policy.json
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-dev-aem-premium-nrg-cert-private-key"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-dev-aem-premium-nrg-cert-private-key"
    }
  )
}



####################
# Create KMS Key (formerly CMK) for NRG Dev - AEM Premium
####################
resource "aws_kms_key" "nrg_dev_aem_premium_kms_key" {
  description              = "KMS Key for encrypting SSL Certs and sharing with NRG Dev - AEM Premium"
  key_usage                = local.nrg_default_kms.key_usage
  customer_master_key_spec = local.nrg_default_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_dev_aem_premium_kms_main_policy.json
  deletion_window_in_days  = local.nrg_default_kms.deletion_window_in_days
  is_enabled               = local.nrg_default_kms.is_enabled
  enable_key_rotation      = local.nrg_default_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-kms-nrg-dev-aem-premium"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kms-nrg-dev-aem-premium"
    }
  )
}

####################
# Create KMS Key Alias
####################
resource "aws_kms_alias" "nrg_dev_aem_premium_kms_alias" {
  name          = "alias/${local.common_name_prefix}-kms-nrg-dev-aem-premium"
  target_key_id = aws_kms_key.nrg_dev_aem_premium_kms_key.key_id
}