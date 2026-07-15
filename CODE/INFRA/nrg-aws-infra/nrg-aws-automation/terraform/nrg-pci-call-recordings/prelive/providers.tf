# Using Terraform Cloud Execution Role
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_pci_prelive]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_pci_prelive}:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-prelive"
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
