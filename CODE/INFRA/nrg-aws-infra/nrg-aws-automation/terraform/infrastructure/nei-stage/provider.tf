provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nei_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nei_stage}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}
