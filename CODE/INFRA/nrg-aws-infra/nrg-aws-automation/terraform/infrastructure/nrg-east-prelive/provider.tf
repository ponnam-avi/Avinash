provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [var.aws_account_id]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_east_prelive}:role/TFC-PreLive"
    session_name = local.session_name
  }
}
