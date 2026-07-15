####################
# Create OE Common Secret whose values will be inserted manually via AWS Console
####################
resource "aws_secretsmanager_secret" "nrg_digital_api_oe_common_secret" {
  name                    = "secrets/kv/digital-api/oe/common"
  description             = "NRG Digital API Common Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-oe-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-common-secret"
    }
  )
}

####################
# Create OE App DB Secret
# The values will be managed by Terraform and arn will be used in aws_db_proxy in datatier.tf
####################
resource "aws_secretsmanager_secret" "nrg_digital_api_rds_cluster_oe_app_db_secret_tf" {
  name                    = "secrets/kv/digital-api/oe/app-db-user-tf"
  description             = "NRG Digital API App DB Secret for Terraform managed key/values"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-oe-app-db-tf-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-app-db-tf-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "nrg_digital_api_rds_cluster_app_db_secret_version" {
  secret_id     = aws_secretsmanager_secret.nrg_digital_api_rds_cluster_oe_app_db_secret_tf.id
  secret_string = jsonencode(local.rds_cluster_app_db_credentials)
}

####################
# Create OE App DB Secret
# The values will be managed by Terraform and arn will be used in aws_db_proxy in datatier.tf
####################
resource "aws_secretsmanager_secret" "nrg_digital_api_rds_cluster_oe_irw_db_secret_tf" {
  name                    = "secrets/kv/digital-api/oe/irw-db-user-tf"
  description             = "NRG Digital API IRW User DB Secret for Terraform managed key/values"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-oe-irw-db-tf-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-irw-db-tf-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "nrg_digital_api_rds_cluster_irw_db_secret_version" {
  secret_id     = aws_secretsmanager_secret.nrg_digital_api_rds_cluster_oe_irw_db_secret_tf.id
  secret_string = jsonencode(local.rds_cluster_irw_db_credentials)
}

####################
# Create OE Common Secret managed by Terraform
####################
resource "aws_secretsmanager_secret" "nrg_digital_api_oe_common_secret_tf" {
  name                    = "secrets/kv/digital-api/oe/common-tf"
  description             = "NRG Digital API Common Secret for Terraform managed key/values"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-oe-common-tf-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-common-tf-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "oe_jwt_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.nrg_digital_api_oe_common_secret_tf.id
  secret_string = jsonencode(local.oe_common_tf_secrets)
}

####################
# Create Brand Specific Secret whose values will be inserted manually via AWS Console
####################
resource "aws_secretsmanager_secret" "nrg_digital_api_recaptcha_brands_secret" {
  for_each                = local.recaptcha_brands
  name                    = "secrets/kv/digital-api/recaptcha/${each.value}"
  description             = "NRG Digital API reCAPTCHA ${title(each.value)} Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-recaptcha-${each.value}-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-recaptcha-${each.value}-secret"
    }
  )
}

####################
# Create Brand Specific Secret whose values will be inserted manually via AWS Console
####################
resource "aws_secretsmanager_secret" "nrg_digital_api_oe_brands_secret" {
  for_each                = local.brands
  name                    = "secrets/kv/digital-api/oe/${each.value}"
  description             = "NRG Digital API OE ${title(each.value)} Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-oe-${each.value}-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-${each.value}-secret"
    }
  )
}

####################
# Create OE Admin Secret whose values will be managed by Terraform
####################
resource "aws_secretsmanager_secret" "nrg_digital_api_oe_admin_secret" {
  name                    = "secrets/kv/digital-api/admin"
  description             = "NRG Digital API OE Admin Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-oe-reliant-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-reliant-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "oe_admin_secrets" {
  secret_id     = aws_secretsmanager_secret.nrg_digital_api_oe_admin_secret.id
  secret_string = jsonencode(local.oe_admin_secrets)
}

####################
# Create GCP DEV Service Account Secret whose values will be managed by Terraform
####################
resource "aws_secretsmanager_secret" "nrg_digial_gcp_dev_shared_project_svc_acct_secret" {
  name                    = "secrets/kv/digital-api/gcp-dev-shared-project-svc-acct"
  description             = "NRG Digital API GCP DEV Shared Project Service Account"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-gcp-dev-shared-project-svc-acct-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-gcp-dev-shared-project-svc-acct-secret"
    }
  )
}
####################
# Create OE Read DB Secret
# The values will be managed by Terraform and arn will be used in aws_db_proxy in datatier.tf
####################
resource "aws_secretsmanager_secret" "nrg_digital_api_rds_cluster_oe_dw_read_secret_tf" {
  name                    = "secrets/kv/digital-api/oe/dw/db-users-tf"
  description             = "NRG Digital API Read-only DB Users Secret for Terraform managed key/values"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-oe-dw-db-users-tf-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-dw-db-users-tf-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "nrg_digital_api_rds_cluster_oe_dw_read_secret_version" {
  secret_id     = aws_secretsmanager_secret.nrg_digital_api_rds_cluster_oe_dw_read_secret_tf.id
  secret_string = jsonencode(local.rds_cluster_oe_dw_read_credentials)
}

resource "aws_secretsmanager_secret" "nrg_digital_api_rds_cluster_oe_biz_read_secret_tf" {
  name                    = "secrets/kv/digital-api/oe/biz/db-users-tf"
  description             = "NRG Digital API Read-only DB Users Secret for Terraform managed key/values"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-oe-biz-read-db-users-tf-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-biz-db-users-tf-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "nrg_digital_datalake_rds_cluster_read_secret_version" {
  secret_id     = aws_secretsmanager_secret.nrg_digital_datalake_rds_cluster_read_secret_tf.id
  secret_string = jsonencode(local.rds_cluster_datalake_read_credentials)
}

resource "aws_secretsmanager_secret" "nrg_digital_datalake_rds_cluster_read_secret_tf" {
  name                    = "secrets/kv/digital-api/oe/datalake/db-users-tf"
  description             = "NRG Digital API Read-only DB Users Secret for Terraform managed key/values"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-oe-datalake-read-db-users-tf-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-datalake-db-users-tf-secret"
    }
  )
}



resource "aws_secretsmanager_secret_version" "nrg_digital_api_rds_cluster_oe_biz_read_secret_version" {
  secret_id     = aws_secretsmanager_secret.nrg_digital_api_rds_cluster_oe_biz_read_secret_tf.id
  secret_string = jsonencode(local.rds_cluster_oe_biz_read_credentials)
}

####################
# Create OE Common Secret whose values will be inserted manually via AWS Console
####################
resource "aws_secretsmanager_secret" "nrg_digital_api_cybersource_common_secret" {
  name                    = "secrets/kv/digital-api/cc/cybersource-services"
  description             = "Cybersource Common Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-cybersource-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-cybersource-common-secret"
    }
  )
}

resource "aws_secretsmanager_secret" "nrg_digital_api_jwt_signer_secret" {
  name                    = "secrets/kv/digital-api/bank/jwt-signer"
  description             = "JWT Signer Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-jwt-signer-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-jwt-signer-secret"
    }
  )
}

resource "random_password" "oe_dw_read_password" {
  length           = 16
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "oe_biz_read_password" {
  length           = 16
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:"
}

####################
# Random password generation
####################
resource "random_password" "master_db_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "oe_app_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "oe_dba_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "oe_irw_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "os_master_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

resource "random_password" "os_app_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

resource "random_password" "jwt_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "datalake_rds_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}


####################
# Create home-api jwt Secret whose values will be managed by Terraform
####################
resource "aws_secretsmanager_secret" "home_api_jwt_creds" {
  name                    = "secrets/kv/home-api/jwt-creds"
  description             = "home-api JWT User Creds"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-jwt-creds"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-jwt-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "home_api_jwt_creds_version" {
  secret_id     = aws_secretsmanager_secret.home_api_jwt_creds.id
  secret_string = random_password.home_api_jwt_password.result
}

resource "random_password" "home_api_jwt_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

####################
# Create Secret for home-api common creds.
####################
resource "aws_secretsmanager_secret" "home_api_common_creds" {
  name                    = "secrets/kv/home-api/common-creds"
  description             = "Secrets for home-api common creds"
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-home-api-common-creds"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-home-api-common-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "home_api_common_creds_version" {
  secret_id     = aws_secretsmanager_secret.home_api_common_creds.id
  secret_string = "replace-with-custom-header-details-in-AWS-Console"
}

data "aws_secretsmanager_secret_version" "home_api_common_creds_version" {
  secret_id  = aws_secretsmanager_secret.home_api_common_creds.id
  depends_on = [aws_secretsmanager_secret_version.home_api_common_creds_version]
}


####################
# Create Spec Services Common Secret whose values will be inserted manually via AWS Console
####################
resource "aws_secretsmanager_secret" "nrg_spec_api_creds_secret" {
  name                    = "secrets/kv/digital-api/spec/common"
  description             = "NRG Specialized APIs User Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-spec-api-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-spec-api-common-secret"
    }
  )
}


####################
# Create Spec Services Common Secret whose values will be inserted manually via AWS Console - As requested by Sanjesh
####################
resource "aws_secretsmanager_secret" "nrg_spec_svc_api_creds_secret" {
  name                    = "secrets/kv/spec/common"
  description             = "NRG Specialized APIs User Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-spec-api-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-spec-api-common-secret"
    }
  )
}

####################
# Create OAM Common Secret whose values will be inserted manually via AWS Console
####################
resource "aws_secretsmanager_secret" "nrg_digital_api_oam_common_secret" {
  name                    = "secrets/kv/digital-api/oam/common"
  description             = "NRG Digital API Common Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-oam-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oam-common-secret"
    }
  )
}


####################
# Create Secret for vivint-dod-api common creds.
####################
resource "aws_secretsmanager_secret" "vivint_dod_api_common_creds" {
  name                    = "secrets/kv/vivint-dod-api/common-creds"
  description             = "Secrets for vivint-dod-api common creds"
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-vivint-dod-api-common-creds"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vivint-dod-api-common-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "vivint_dod_api_common_creds_version" {
  secret_id     = aws_secretsmanager_secret.vivint_dod_api_common_creds.id
  secret_string = "replace-with-credentials-in-AWS-Console"
}

data "aws_secretsmanager_secret_version" "vivint_dod_api_common_creds_version" {
  secret_id  = aws_secretsmanager_secret.vivint_dod_api_common_creds.id
  depends_on = [aws_secretsmanager_secret_version.vivint_dod_api_common_creds_version]
}

####################
# Create OAM Common Secret whose values will be inserted manually via AWS Console
####################
resource "aws_secretsmanager_secret" "nrg_mobile_api_oam_common_secret" {
  name                    = "secrets/kv/mobile-api/common-creds"
  description             = "NRG Mobile API Common Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-mobile-api-oam-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mobile-api-oam-common-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "mobile_api_common_creds_version" {
  secret_id     = aws_secretsmanager_secret.nrg_mobile_api_oam_common_secret.id
  secret_string = "replace-with-credentials-in-AWS-Console"
}

data "aws_secretsmanager_secret_version" "mobile_api_common_creds_version" {
  secret_id  = aws_secretsmanager_secret.nrg_mobile_api_oam_common_secret.id
  depends_on = [aws_secretsmanager_secret_version.mobile_api_common_creds_version]
}

####################
# Create Secret for for ciam fusionauth creds.
####################
resource "aws_secretsmanager_secret" "digital_api_ciam_fusionauth_creds" {
  name                    = "secrets/kv/digital-api/ciam/fusionauth-creds"
  description             = "Secrets for ciam fusionauth creds"
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-ciam-fusionauth-creds"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ciam-fusionauth-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "digital_api_ciam_fusionauth_creds_version" {
  secret_id     = aws_secretsmanager_secret.digital_api_ciam_fusionauth_creds.id
  secret_string = "replace-with-credentials-in-AWS-Console"
}

data "aws_secretsmanager_secret_version" "digital_api_ciam_fusionauth_creds_version" {
  secret_id  = aws_secretsmanager_secret.digital_api_ciam_fusionauth_creds.id
  depends_on = [aws_secretsmanager_secret_version.digital_api_ciam_fusionauth_creds_version]
}


####################
# Create Secret for for ciam azure-creds.
####################
resource "aws_secretsmanager_secret" "digital_api_ciam_azure_creds" {
  name                    = "secrets/kv/digital-api/ciam/azure-creds"
  description             = "Secrets for ciam azure creds"
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-ciam-azure-creds"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ciam-azure-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "digital_api_ciam_azure_creds_version" {
  secret_id     = aws_secretsmanager_secret.digital_api_ciam_azure_creds.id
  secret_string = "replace-with-credentials-in-AWS-Console"
}

data "aws_secretsmanager_secret_version" "digital_api_ciam_azure_creds_version" {
  secret_id  = aws_secretsmanager_secret.digital_api_ciam_azure_creds.id
  depends_on = [aws_secretsmanager_secret_version.digital_api_ciam_azure_creds_version]
}

####################
# Create Secret for for nrg-utility mfa common.
####################
resource "aws_secretsmanager_secret" "digital_api_nrg_utility_mfa_common" {
  name                    = "secrets/kv/digital-api/nrg-utility/mfa/common" 
  description             = "Secrets for nrg utility mfa common"
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nrg-utility-mfa-common"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-utility-mfa-common"
    }
  )
}

resource "aws_secretsmanager_secret_version" "digital_api_nrg_utility_mfa_common_version" {
  secret_id     = aws_secretsmanager_secret.digital_api_nrg_utility_mfa_common.id
  secret_string = "replace-with-credentials-in-AWS-Console"
}

data "aws_secretsmanager_secret_version" "digital_api_nrg_utility_mfa_common_version" {
  secret_id  = aws_secretsmanager_secret.digital_api_nrg_utility_mfa_common.id
  depends_on = [aws_secretsmanager_secret_version.digital_api_nrg_utility_mfa_common_version]
}

####################
# mobile-api jwt Secret whose values will be managed by Terraform
####################
resource "aws_secretsmanager_secret" "mobile_api_jwt_creds" {
  name                    = "secrets/kv/digital-api/mobile-api/jwt-creds"
  description             = "mobile-api JWT User Creds"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-jwt-creds"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-jwt-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "mobile_api_jwt_creds_version" {
  secret_id     = aws_secretsmanager_secret.mobile_api_jwt_creds.id
  secret_string = random_password.mobile_api_jwt_password.result
}

resource "random_password" "mobile_api_jwt_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

####################
# paybank-api jwt Secret whose values will be managed by Terraform
####################
resource "aws_secretsmanager_secret" "paybank_api_jwt_creds" {
  name                    = "secrets/kv/digital-api/paybank-api/jwt-creds"
  description             = "paybank-api JWT User Creds"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-jwt-creds"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-jwt-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "paybank_api_jwt_creds_version" {
  secret_id     = aws_secretsmanager_secret.paybank_api_jwt_creds.id
  secret_string = random_password.paybank_api_jwt_password.result
}

resource "random_password" "paybank_api_jwt_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

####################
# mobile-api Common Secret whose values will be inserted manually via AWS Console
####################
resource "aws_secretsmanager_secret" "mobile_api_common_secret" {
  name                    = "secrets/kv/digital-api/mobile-api/common-creds"
  description             = "Mobile API Common Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-mobile-api-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mobile-api-common-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "digital_mobile_api_common_creds_version" {
  secret_id     = aws_secretsmanager_secret.mobile_api_common_secret.id
  secret_string = "replace-with-credentials-in-AWS-Console"
}

data "aws_secretsmanager_secret_version" "digital_mobile_api_common_creds_version" {
  secret_id  = aws_secretsmanager_secret.mobile_api_common_secret.id
  depends_on = [aws_secretsmanager_secret_version.digital_mobile_api_common_creds_version]
}

####################
# paybank-api Common Secret whose values will be inserted manually via AWS Console
####################
resource "aws_secretsmanager_secret" "paybank_api_common_secret" {
  name                    = "secrets/kv/digital-api/paybank-api/common-creds"
  description             = "paybank API Common Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-paybank-api-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-paybank-api-common-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "paybank_api_common_creds_version" {
  secret_id     = aws_secretsmanager_secret.paybank_api_common_secret.id
  secret_string = "replace-with-credentials-in-AWS-Console"
}

data "aws_secretsmanager_secret_version" "paybank_api_common_creds_version" {
  secret_id  = aws_secretsmanager_secret.paybank_api_common_secret.id
  depends_on = [aws_secretsmanager_secret_version.paybank_api_common_creds_version]
}

####################
# Create a paybank-api bank private key binary form data Secret.
####################
resource "aws_secretsmanager_secret" "paybank_api_bank_key_binary_secret" {
  name        = "secrets/kv/digital-api/paybank-api/bank-private-key"
  description = "paybank api private key Binary secret data"

  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-paybank-api-bank-key-binary-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-paybank-api-bank-key-binary-secret"
    }
  )
}

####################
# Create the bank-api bank private key binary secret version
####################
resource "aws_secretsmanager_secret_version" "paybank_api_bank_key_binary_secret_version" {
  secret_id     = aws_secretsmanager_secret.paybank_api_bank_key_binary_secret.id
  secret_binary = base64encode("your-binary-data-here")
}

data "aws_secretsmanager_secret_version" "paybank_api_bank_key_binary_secret_version" {
  secret_id  = aws_secretsmanager_secret.paybank_api_bank_key_binary_secret.id
  depends_on = [aws_secretsmanager_secret_version.paybank_api_bank_key_binary_secret_version]
}


####################
# sms-api Common Secret whose values will be inserted manually via AWS Console
####################
resource "aws_secretsmanager_secret" "sms_api_common_secret" {
  name                    = "secrets/kv/digital-api/sms-api/common-creds"
  description             = "SMS API Common Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-sms-api-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-sms-api-common-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "sms_api_common_creds_version" {
  secret_id     = aws_secretsmanager_secret.sms_api_common_secret.id
  secret_string = "replace-with-credentials-in-AWS-Console"
}

data "aws_secretsmanager_secret_version" "sms_api_common_creds_version" {
  secret_id  = aws_secretsmanager_secret.sms_api_common_secret.id
  depends_on = [aws_secretsmanager_secret_version.sms_api_common_creds_version]
}

####################
# Create a renew-home-api bank private key binary form data Secret.
####################
resource "aws_secretsmanager_secret" "renew_home_api_key_binary_secret" {
  name        = "secrets/kv/digital-api/oam/rh-private-key"
  description = "renew home api private key Binary secret data"

  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-renew-home-api-key-binary-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-renew-home-api-key-binary-secret"
    }
  )
}

####################
# Create the renew-home-api private key binary secret version
####################
resource "aws_secretsmanager_secret_version" "renew_home_api_key_binary_secret_version" {
  secret_id     = aws_secretsmanager_secret.renew_home_api_key_binary_secret.id
  secret_binary = base64encode("your-binary-data-here")
}

data "aws_secretsmanager_secret_version" "renew_home_api_key_binary_secret_version" {
  secret_id  = aws_secretsmanager_secret.renew_home_api_key_binary_secret.id
  depends_on = [aws_secretsmanager_secret_version.renew_home_api_key_binary_secret_version]
}
