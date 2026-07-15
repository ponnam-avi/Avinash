provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.homeprotection_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.homeprotection_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get Terraform state from nrgp-hpwl-prod workspace
####################
data "terraform_remote_state" "nrgp_hpwl_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrgp-hpwl-prod"
    }
  }
}

####################
# Get Terraform state from infrastructure-homeprotection-prod workspace
####################
data "terraform_remote_state" "infrastructure_homeprotection_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-homeprotection-prod"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network-core Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace_core" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network-prod Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-prod"
    }
  }
}

####################
# Create CloudWatch log group for payment consent records
####################
resource "aws_cloudwatch_log_group" "nrg_nrgp_oam_prod_payment_consent_log_group" {
  for_each          = toset(local.payment_consent_logs)
  name              = "${local.common_name_prefix}-${each.key}-payment-consent"
  retention_in_days = 0

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.key}-payment-consent"
    OWResourceName = "${local.resource_name_prefix}-${each.key}-payment-consent-log-group"
  })
}
