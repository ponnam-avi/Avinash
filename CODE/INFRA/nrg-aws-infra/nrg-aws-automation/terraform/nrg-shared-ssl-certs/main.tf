provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.shared_network]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.shared_network}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Create Data Resource for each project that needs to access the SSL certificate info from Secrets Manager to use in custom resource policy for the Secret
#
# Note: Each account that need access to read the SSL Certificate Secrets are added here
#
####################

####################
# Get Terraform State from ee-prod-compareplans Workspace
####################
data "terraform_remote_state" "ee_prod_compareplans_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "ee-compareplans-prod"
    }
  }
}

####################
# Get Terraform State from terraform-cloud-user Workspace
#
# Note: This is used to allow Terraform cloud account to read secrets/KMS to create ACM in spoke account projects
#
####################
data "terraform_remote_state" "terraform_cloud_user_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "terraform-cloud-user"
    }
  }
}



############# Common Code to create secrets (in shared network account) for ssl certs and necessary KMS resources : START ####################

module "digital_shared_ssl_certs_secrets" {
  source  = "app.terraform.io/nrg-digital/digital-shared-ssl-cert-secrets/aws"

  for_each                        = local.ssl_certs
  company                         = local.company
  brand                           = local.brand
  project                         = local.project  
  host_aws_account_name           = replace(each.key, "_", "-")
  host_aws_account_id             = each.value.host_aws_account_id
  cert_fqdns                      = each.value.cert_fqdns
  kms_key                         = aws_kms_key.digital_shared_ssl_kms_key.arn
  host_aws_account_tfc_principals = each.value.host_aws_account_tfc_principals
  common_tags                     = local.common_tags
}

####################
# Create IAM Policy Document for AWS KMS policy to allow Access to Digital AWS Accounts hosting sites
####################
data "aws_iam_policy_document" "digital_shared_ssl_certs_kms_main_policy" {
  version = "2012-10-17"

  statement {
    sid     = "KMSRoot"
    effect  = "Allow"
    actions = local.kms_full_access
    resources = [
      "*"
    ]
    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:iam::${local.aws_account_id.shared_network}:root"
      ]
    }
  }

  statement {
    sid     = "NRGDigitalHostAWSAccountAccess"
    effect  = "Allow"
    actions = ["kms:Decrypt"]
    resources = [
      "*"
    ]
    condition {
      test     = "StringEquals"
      variable = "kms:ViaService"
      values = [
        "secretsmanager.${local.aws_region}.amazonaws.com"
      ]
    }
    principals {
      type = "AWS"
      identifiers = flatten([
        for host_aws_account_details in local.ssl_certs : host_aws_account_details.host_aws_account_tfc_principals        
      ])
    }
  }
}


####################
# Create KMS Key (formerly CMK) for All Digital AWS Accounts hosting sites.
####################
resource "aws_kms_key" "digital_shared_ssl_kms_key" {
  description              = "KMS Key for encrypting SSL Certs and sharing with All digital AWS Accounts - AEM Premium"
  key_usage                = local.nrg_default_kms.key_usage
  customer_master_key_spec = local.nrg_default_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.digital_shared_ssl_certs_kms_main_policy.json
  deletion_window_in_days  = local.nrg_default_kms.deletion_window_in_days
  is_enabled               = local.nrg_default_kms.is_enabled
  enable_key_rotation      = local.nrg_default_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-kms-digital-shared-ssl-certs"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kms-digital-shared-ssl-certs"
    }
  )
}

####################
# Create KMS Key Alias
####################
resource "aws_kms_alias" "digital_shared_ssl_kms_alias" {
  name          = "alias/${local.common_name_prefix}-kms-digital-shared-ssl-certs"
  target_key_id = aws_kms_key.digital_shared_ssl_kms_key.key_id
}

############# Common Code to create secrets (in shared network account) for ssl certs and necessary KMS resources : END   ####################