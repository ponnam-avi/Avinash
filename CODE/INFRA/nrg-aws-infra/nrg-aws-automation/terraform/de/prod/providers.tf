provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de}:role/TFC-Prod"
    session_name = "svc-terraform-cloud"
  }
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.8.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.1"
    }
  }
}