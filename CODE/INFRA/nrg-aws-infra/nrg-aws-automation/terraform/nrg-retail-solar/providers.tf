provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_retail_solar_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_retail_solar_dev}:role/TFC-Prod"
    session_name = "svc-terraform-cloud"
  }
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.84.0"
    }
  }
}