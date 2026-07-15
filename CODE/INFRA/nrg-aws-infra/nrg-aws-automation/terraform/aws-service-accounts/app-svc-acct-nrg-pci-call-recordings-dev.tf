####################
# Get Terraform State from nrg-pci-call-recordings Workspace
####################
data "terraform_remote_state" "nrg_dev_pci_call_recordings" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-pci-call-recordings-dev"
    }
  }
}

####################
# Create Project specific IAM Policy for s3 buckets (PCI Call Recordings)
####################
data "aws_iam_policy_document" "nrg_pci_call_recordings_dev_s3_readwrite_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.s3_rw_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_dev_pci_call_recordings.outputs.s3_cxone_bucket_id}*"
    ]
 }
}
####################
# Setup ADO Service Account for transferring files PCI Call Records from s3 bucket
####################
resource "aws_iam_user" "nrg_pci_call_recordings_dev_user" {
  name = "svc-app-acct-nrg-pci-call-recordings-dev"
}

module "terraform_cloud_nrg_pci_call_recordings_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_pci_dev
  }

  role_name            = "svc-app-acct-pci-call-recordings-dev"
  role_description     = "Cross-account Role to transfer historical call recordings to s3 bucket in nrg-pci-dev aws account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.nrg_pci_call_recordings_dev_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_PCI_Dev_Call_recordings_access = data.aws_iam_policy_document.nrg_pci_call_recordings_dev_s3_readwrite_policy.json
  }
}

resource "aws_iam_user_policy" "nrg_pci_call_recordings_dev_assume_role_policy" {
  user = aws_iam_user.nrg_pci_call_recordings_dev_user.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_pci_call_recordings_dev.role_arn}"
        ]
      }
    }
  POLICY
}
