provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [var.aws_account_id]
  assume_role {
    role_arn     = "arn:aws:iam::${var.aws_account_id}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}