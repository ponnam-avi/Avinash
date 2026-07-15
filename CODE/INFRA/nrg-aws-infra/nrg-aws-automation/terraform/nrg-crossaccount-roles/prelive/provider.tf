provider "aws" {
  region              = "us-east-1"
  allowed_account_ids = ["627895539472"]
  assume_role {
      role_arn     = "arn:aws:iam::627895539472:role/TFC-PreLive"
      session_name = "svc-terraform-cloud-prelive"
    }
}