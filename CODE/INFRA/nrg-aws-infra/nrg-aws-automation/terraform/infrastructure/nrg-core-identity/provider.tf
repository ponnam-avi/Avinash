provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_core_identity]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_core_identity}:role/TFC-Prod"
    session_name = "svc-terraform-cloud"
  }
}
