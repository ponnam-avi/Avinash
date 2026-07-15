provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_hawkeye_prelive]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_hawkeye_prelive}:role/TFC-PreLive"
    session_name = "svc-terraform-cloud"
  }
}

####################################
# Get Terraform State from infrastructure-nrg-hawkeye-prelive Workspace
####################################
data "terraform_remote_state" "nrg-hawkeye-prelive_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-hawkeye-prelive"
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
      name = "infrastructure-nrg-shared-network-prelive"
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
