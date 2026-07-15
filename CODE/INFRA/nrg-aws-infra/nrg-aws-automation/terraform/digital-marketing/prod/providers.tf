provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.digital_marketing]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.digital_marketing}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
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