provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_canada_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_canada_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
}
