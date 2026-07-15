provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.homeprotection_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.homeprotection_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get Terraform state from nrgp-hpwl-dev workspace
####################
data "terraform_remote_state" "nrgp_hpwl_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrgp-hpwl-dev"
    }
  }
}

####################
# Get Terraform state from infrastructure-homeprotection-dev workspace
####################
data "terraform_remote_state" "infrastructure_homeprotection_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-homeprotection-dev"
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
# Get Terraform State from infrastructure-nrg-shared-network-dev Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-dev"
    }
  }
}

####################
# Create CloudWatch log group for payment consent records
####################
resource "aws_cloudwatch_log_group" "nrg_nrgp_oam_dev_payment_consent_log_group" {
  for_each          = local.payment_consent_log_instances
  name              = "${local.common_name_prefix}-${each.key}-payment-consent"
  retention_in_days = 0

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.key}-payment-consent"
    OWResourceName = "${local.resource_name_prefix}-${each.key}-payment-consent-log-group"
  })
}
