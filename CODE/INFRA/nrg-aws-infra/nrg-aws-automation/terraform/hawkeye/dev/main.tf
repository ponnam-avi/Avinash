provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_hawkeye_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_hawkeye_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud"
  }
}

####################################
# Get Terraform State from infrastructure-nrg-hawkeye-dev Workspace
####################################
data "terraform_remote_state" "nrg-hawkeye-dev_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-hawkeye-dev"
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
      name = "infrastructure-nrg-shared-network-dev"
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
