provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_dehq_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_dehq_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}
