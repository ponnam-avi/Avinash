provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_sandbox]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.reliant_sandbox}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

provider "hcp" {}

# upgrading tfc provider to 6.28.0
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.28.0"
    }
    hcp = {
      source  = "hashicorp/hcp"
      version = "0.78.0"
    }
  }
}