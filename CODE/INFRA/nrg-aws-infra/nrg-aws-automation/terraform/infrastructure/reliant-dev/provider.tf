provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.reliant_dev}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}
