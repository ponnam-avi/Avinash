provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.shared_network]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.shared_network}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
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
      name = "infrastructure-nrg-shared-network"
    }
  }
}

####################
# Get Terraform State from nrg-sitecore-dev Workspace
####################
/* data "terraform_remote_state" "nrg_sitecore_dev_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-sitecore-dev"
    }
  }
} */

####################
# Get Terraform State from nrg-sitecore-stage Workspace
####################
/* data "terraform_remote_state" "nrg_sitecore_stage_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-sitecore-stage"
    }
  }
} */

####################
# Get Terraform State from nrg-sitecore-prod Workspace
####################
/* data "terraform_remote_state" "nrg_sitecore_prod_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-sitecore-prod"
    }
  }
}
 */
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
# Invoke Module to create NRG Shared Wintel ec2 IAM Role
####################
module "nrg_shared_wintel_ec2_iam_role_prod" {
  source = "../modules/cross-account-role"

  role_name        = "svc-nrg-shared-wintel-ec2-iam-role-${local.environment}"
  role_description = "NRG Shared Wintel ec2 IAM Role"

  trusted_arns = [
    "ec2.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Shared_Wintel_ec2_Access            = data.aws_iam_policy_document.nrg_shared_wintel_ec2_access.json
    NRG_Shared_Wintel_ec2_Cloudwatch_Access = data.aws_iam_policy_document.nrg_shared_wintel_ec2_cloudwatch_access.json
    NRG_Shared_Wintel_KMS_Access            = data.aws_iam_policy_document.nrg_shared_wintel_kms_main_access.json
    NRG_Shared_Wintel_SecretsManager_Access = data.aws_iam_policy_document.nrg_shared_wintel_shared_secret_access.json
  }
}
