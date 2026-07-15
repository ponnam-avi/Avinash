provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_hawkeye_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_hawkeye_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud"
  }
}

####################################
# Get Terraform State from infrastructure-nrg-hawkeye-stage Workspace
####################################
data "terraform_remote_state" "nrg-hawkeye-stage_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-hawkeye-stage"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-stage"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network-core Workspace
####################
data "terraform_remote_state" "nrg_shared_network_core_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}
