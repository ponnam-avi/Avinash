provider "aws" {
  region              = "us-east-1"
  allowed_account_ids = ["672768401590"]
  assume_role {
      role_arn     = "arn:aws:iam::672768401590:role/TFC"
      session_name = "svc-terraform-cloud-dev"
    }
}