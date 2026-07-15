####################
# Create Project specific IAM Policy for s3 buckets (PCI Call Recordings)
####################
data "aws_iam_policy_document" "nrg_pci_call_recordings_prod_agr_s3_readwrite_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.s3_rw_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_prod_pci_call_recordings.outputs.s3_agr_bucket_id}*"
    ]
 }
}
####################
# Setup ADO Service Account for transferring files PCI Call Records from s3 bucket
####################
resource "aws_iam_user" "nrg_pci_call_recordings_prod_agr_user" {
  name = "svc-e2e-nrg-pci-prod-call-recordings-agr"
}

module "terraform_cloud_nrg_pci_call_recordings_prod_agr" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_pci_prod
  }

  role_name            = "svc-nrg-pci-prod-call-recordings-agr-access"
  role_description     = "Cross-account Role for agr to transfer historical call recordings to s3 bucket in nrg-pci-prod aws account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.nrg_pci_call_recordings_prod_agr_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_PCI_Prod_Call_recordings_agr_access = data.aws_iam_policy_document.nrg_pci_call_recordings_prod_agr_s3_readwrite_policy.json
  }
}

resource "aws_iam_user_policy" "nrg_pci_call_recordings_prod_agr_assume_role_policy" {
  user = aws_iam_user.nrg_pci_call_recordings_prod_agr_user.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_pci_call_recordings_prod_agr.role_arn}"
        ]
      }
    }
  POLICY
}
