provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.homeprotection_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.homeprotection_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get Terraform state from nrgp-hpwl-stage workspace
####################
data "terraform_remote_state" "nrgp_hpwl_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrgp-hpwl-stage"
    }
  }
}

####################
# Get Terraform state from infrastructure-homeprotection-stage workspace
####################
data "terraform_remote_state" "infrastructure_homeprotection_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-homeprotection-stage"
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
# Get Terraform State from infrastructure-nrg-shared-network-stage Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-stage"
    }
  }
}

####################
# Create CloudWatch log group for payment consent records
####################
resource "aws_cloudwatch_log_group" "nrg_nrgp_oam_stage_payment_consent_log_group" {
  for_each          = toset(local.payment_consent_logs)
  name              = "${local.common_name_prefix}-${each.key}-payment-consent"
  retention_in_days = 0

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.key}-payment-consent"
    OWResourceName = "${local.resource_name_prefix}-${each.key}-payment-consent-log-group"
  })
}
