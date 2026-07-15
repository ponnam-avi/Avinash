provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.reliant_prod}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.8.0"
    }
  }
}