provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.gme]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.gme}:role/TFC-Dev"
    session_name = "svc-terraform-cloud"
  }
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.28.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.1"
    }
  }
}