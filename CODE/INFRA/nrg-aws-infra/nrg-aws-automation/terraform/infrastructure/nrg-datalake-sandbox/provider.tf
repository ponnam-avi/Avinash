provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_sandbox]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_sandbox}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}
