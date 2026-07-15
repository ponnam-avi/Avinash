provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg-vpp-registration-dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg-vpp-registration-dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud"
  }

  // CloudOps mandatory tags
  default_tags {
    tags = {
      "nrg:TaggingVersion"      = "1.1"
      "nrg:BusinessApp"         = "nrg-ccoe"
      "nrg:CompanyCode"         = "2604"
      "nrg:CostCenter"          = "241518"
      "nrg:Environment"         = "dev"
      "nrg:TerraformWorkspace"  = "nrg-vpp-registration-dev"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-dev Workspace
####################
data "terraform_remote_state" "nrg_dev_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-vpp-registration-dev"
    }
  }
}

####################
# Get Terraform State from nrg-vpp-registration-dev Workspace
####################
data "terraform_remote_state" "nrg-vpp-registration-dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-vpp-registration-dev"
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
