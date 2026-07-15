provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_canada_prelive]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_canada_prelive}:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-prelive"
  }
}
