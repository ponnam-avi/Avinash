####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg-virtualdesktop-dr]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg-virtualdesktop-dr}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}
