provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.digital_marketing]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.digital_marketing}:role/TFC-Stage"
    session_name = "svc-terraform-cloud"
  }
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.28.0"
    }
  }
}