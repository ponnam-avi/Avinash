####################
# NOTE:
#       The ADO service account has a dependency on the Digital Home Shared Tooling Prod Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from digital-home-shared-tooling-prod Workspace
####################
data "terraform_remote_state" "digital_home_shared_tooling_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-shared-tooling-digital-home-prod-ecr"
    }
  }
}

####################
# Get Terraform State from infrastructure-digital-home-shared-tooling-prod Workspace
####################
data "terraform_remote_state" "shared_tooling_prod_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-tooling-prod"
    }
  }
}


####################
# Create Project specific IAM Policy for ECR
####################
data "aws_iam_policy_document" "nrg_shared_tooling_prod_digital_home_ecr_management_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ECRAccess"
    effect  = "Allow"
    actions = local.ecr_deploy_actions
    resources = [
      "arn:aws:ecr:${local.aws_region}:${local.aws_account_id.nrg_shared_tooling_prod}:repository/digital-home/*"
    ]
  }

  statement {
    sid     = "ECRAuthActions"
    effect  = "Allow"
    actions = local.ecr_auth_actions
    resources = [
      "*"
    ]
  }
}

####################
# Setup ADO Service Account for Prod Environment
####################
resource "aws_iam_user" "svc_azure_devops_cloud_digital_home_shared_tooling_prod" {
  name = "svc-ado-digital-home-shared-tooling-deploy-prod"
}

module "terraform_cloud_digital_home_shared_tooling_prod_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_shared_tooling_prod
  }

  role_name        = "svc-ado-digital-home-shared-tooling-deploy-prod"
  role_description = "Cross-account Role for Azure DevOps for Digital Home Shared Tooling Prod"

  trusted_arns         = [aws_iam_user.svc_azure_devops_cloud_digital_home_shared_tooling_prod.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_Shared_Tooling_Prod_Digital_Home_ECR_Deploy = data.aws_iam_policy_document.nrg_shared_tooling_prod_digital_home_ecr_management_policy.json
  }
}

resource "aws_iam_user_policy" "ado_digital_home_shared_tooling_prod_assume_role_policy" {
  user = aws_iam_user.svc_azure_devops_cloud_digital_home_shared_tooling_prod.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_digital_home_shared_tooling_prod_role.role_arn}"
        ]
      }
    }
  POLICY
}