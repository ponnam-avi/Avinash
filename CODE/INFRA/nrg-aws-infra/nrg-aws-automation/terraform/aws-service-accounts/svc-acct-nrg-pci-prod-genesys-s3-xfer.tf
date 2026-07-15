####################
# NOTE:
#       The ADO service account has a dependency on the NRG Genesys PureCloud Integration Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from nrg-genesys-purecloud-integration Workspace
####################
data "terraform_remote_state" "nrg_prod_genesys_purecloud_integration" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-genesys-purecloud-integration"
    }
  }
}

####################
# Create Project specific IAM Policy for s3 buckets (Genesys PureCloud Integration)
####################
data "aws_iam_policy_document" "nrg_pci_prod_genesys_purecloud_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid     = "S3ReadObject"
    effect  = "Allow"
    actions = local.s3_read_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_prod_genesys_purecloud_integration.outputs.s3_genesys_purecloud_bucket_id}*"
    ]
  }

  statement {
    sid     = "S3ListBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_prod_genesys_purecloud_integration.outputs.s3_genesys_purecloud_bucket_id}*"
    ]
  }
}

####################
# Setup ADO Service Account for transferring files Genesys Call Records from s3 bucket to on-prem
####################
resource "aws_iam_user" "nrg_pci_prod_genesys_s3_xfer_user" {
  name = "svc-nrg-pci-prod-genesys-s3-xfer"
}

module "terraform_cloud_nrg_pci_prod_genesys_s3_xfer" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_pci_prod
  }

  role_name            = "svc-nrg-pci-prod-genesys-s3-xfer"
  role_description     = "Cross-account Role for Genesys Call Records s3 File Xfer for NRG PCI Prod"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.nrg_pci_prod_genesys_s3_xfer_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_PCI_Prod_Genesys_S3_xfer = data.aws_iam_policy_document.nrg_pci_prod_genesys_purecloud_s3_deploy_policy.json
  }
}

resource "aws_iam_user_policy" "nrg_pci_prod_genesys_s3_xfer_assume_role_policy" {
  user = aws_iam_user.nrg_pci_prod_genesys_s3_xfer_user.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_pci_prod_genesys_s3_xfer.role_arn}"
        ]
      }
    }
  POLICY
}
