####################
# Get Terraform state from infrastructure-pci-prelive workspace
####################
data "terraform_remote_state" "pci_prelive_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-pci-prelive"
    }
  }
}

####################
# Get Terraform state from infrastructure-pci-prelive workspace
####################
data "terraform_remote_state" "pci_call_archival_prelive_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-pci-call-recordings-prelive"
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
# Get Terraform State from infrastructure-nrg-prelive Workspace
####################
data "terraform_remote_state" "nrg_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-prelive"
    }
  }
}

#####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
#####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_core_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}

####################
# Get Terraform State from terraform-cloud-user Workspace
####################
data "terraform_remote_state" "nrg_shared_tooling_digital_home_prod_image_builder_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-shared-tooling-digital-home-prod-image-builder"
    }
  }
}

####################
# Get Terraform State from terraform-cloud-user Workspace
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

####################
# Get reference to VPC from Terraform Cloud state
#
# Note: vpc_id is used throughout project
####################
data "aws_vpc" "nrg_pci_aws_vpc" {
  id = data.terraform_remote_state.pci_prelive_infrastructure_workspace.outputs.vpc_id
}

####################
# Create Instance Profile
####################
resource "aws_iam_instance_profile" "dynatrace_activegate_instance_profile" {
  name = "${local.common_name_prefix}-instance-profile"
  role = module.dynatrace_activegate_ec2_iam_role.role_name
}