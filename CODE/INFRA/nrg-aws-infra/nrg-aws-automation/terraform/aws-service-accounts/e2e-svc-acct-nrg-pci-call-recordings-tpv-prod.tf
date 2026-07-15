####################
# Get Terraform State from nrg-pci-call-recordings Workspace
####################
data "terraform_remote_state" "nrg_prod_pci_call_recordings" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-pci-call-recordings-prod"
    }
  }
}

####################
# Create Project specific IAM Policy for s3 buckets (PCI Call Recordings)
####################
data "aws_iam_policy_document" "nrg_pci_call_recordings_prod_tpv_s3_readwrite_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid = "AllowS3ReadWriteAccessToObjectsInNRGPciCallRecordingsBucket"
    effect  = "Allow"
    actions = local.s3_rw_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_prod_pci_call_recordings.outputs.s3_tpv_bucket_id}*"
    ]
 }
}
####################
# Setup ADO Service Account for transferring files PCI Call Records from s3 bucket
####################
resource "aws_iam_user" "nrg_pci_call_recordings_prod_tpv_user" {
  name = "svc-e2e-nrg-pci-prod-call-recordings-tpv"
}

module "terraform_cloud_nrg_pci_call_recordings_prod_tpv" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_pci_prod
  }

  role_name            = "svc-nrg-pci-prod-call-recordings-tpv-access"
  role_description     = "Cross-account Role for tpv to transfer historical call recordings to s3 bucket in nrg-pci-prod aws account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.nrg_pci_call_recordings_prod_tpv_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_PCI_Prod_Call_recordings_tpv_access = data.aws_iam_policy_document.nrg_pci_call_recordings_prod_tpv_s3_readwrite_policy.json
  }
}

resource "aws_iam_user_policy" "nrg_pci_call_recordings_prod_tpv_assume_role_policy" {
  user = aws_iam_user.nrg_pci_call_recordings_prod_tpv_user.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": [
      {
        "Sid":"AllowAssumeRoleForNRGPciCallRecordingsTPV",
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_pci_call_recordings_prod_tpv.role_arn}"
        ]
      },
      {
      "Sid":"IpRestrictionIAMPolicyForIAMUser",
      "Effect": "Deny",
      "Action": "*",
      "Resource": "*",
      "Condition": {
        "NotIpAddress": {
          "aws:SourceIp": [
            "162.243.21.179",
            "52.205.152.26",
            "3.223.68.220",
            "3.209.123.43",
            "52.201.118.120",
            "34.206.26.21",
            "35.81.146.163",
            "54.186.236.201",
            "3.98.189.139"
          ]
        },
        "BoolIfExists": {
          "aws:ViaAWSService": "false"
        }
      }
    }]

    }
  POLICY
}