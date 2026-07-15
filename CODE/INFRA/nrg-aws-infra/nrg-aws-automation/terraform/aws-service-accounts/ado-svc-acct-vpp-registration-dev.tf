####################
# NOTE:
#       The ADO service account has a dependency on the VPP Registration Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from infrastructure-nrg-vpp-registration-dev Workspace
####################
data "terraform_remote_state" "nrg_vpp_registration_dev_infra" {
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
data "terraform_remote_state" "nrg_vpp_registration_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-vpp-registration-dev"
    }
  }
}

####################
# Create Project specific IAM Policy for ECR
####################
data "aws_iam_policy_document" "nrg_vpp_ecr_management_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ECRAccess"
    effect  = "Allow"
    actions = local.ecr_deploy_actions
    resources = [
      "arn:aws:ecr:${local.aws_region}:${local.aws_account_id.nrg_vpp_registration_dev}:repository/vpp_image_repo"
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
# Setup ADO Service Account for Dev Environment
####################
resource "aws_iam_user" "ado_svc_acct_nrg_vpp_registration_dev" {
  name = "ado-svc-acct-nrg-vpp-registration-dev"
}

module "terraform_cloud_digital_home_shared_vpp_registration_dev_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_vpp_registration_dev
  }

  role_name        = "ado-svc-acct-nrg-vpp-registration-dev"
  role_description = "VPP Account Role for Azure DevOps pipeline deployment of images to ECR"

  trusted_arns         = [aws_iam_user.ado_svc_acct_nrg_vpp_registration_dev.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_VPP_Registration_ECR_Deploy = data.aws_iam_policy_document.nrg_vpp_ecr_management_policy.json
  }
}

resource "aws_iam_user_policy" "ado_svc_acct_nrg_vpp_registration_dev_policy" {
  user = aws_iam_user.ado_svc_acct_nrg_vpp_registration_dev.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_digital_home_shared_vpp_registration_dev_role.role_arn}"
        ],
        "Condition": {
                "StringEquals": {
                    "sts:RoleSessionName": "AWSPipelineSession"
                }
            }
      }
    }
  POLICY
}
