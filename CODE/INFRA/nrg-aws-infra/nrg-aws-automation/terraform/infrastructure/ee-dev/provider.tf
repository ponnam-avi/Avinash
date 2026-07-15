provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ee_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.ee_dev}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}
