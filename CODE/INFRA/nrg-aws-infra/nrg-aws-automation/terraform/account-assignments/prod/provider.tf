locals {
  master_account_id = "064447660393"
}


provider "aws" {
  region              = "us-east-1"
  allowed_account_ids = [local.master_account_id]
  assume_role {
    role_arn     = "arn:aws:iam::${local.master_account_id}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}
