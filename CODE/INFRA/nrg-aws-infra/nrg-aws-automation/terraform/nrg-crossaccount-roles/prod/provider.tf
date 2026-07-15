provider "aws" {
  region              = "us-east-1"
  allowed_account_ids = ["746885600131"]
  assume_role {
      role_arn     = "arn:aws:iam::746885600131:role/TFC-Prod"
      session_name = "svc-terraform-cloud-prod"
    }
}