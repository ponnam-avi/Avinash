provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_ccoe_governance]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_ccoe_governance}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}
