provider "aws" {
  region              = "us-east-1"
  allowed_account_ids = ["130766781326"]
  assume_role {
      role_arn     = "arn:aws:iam::130766781326:role/TFC-Stage"
      session_name = "svc-terraform-cloud-stage"
    }
}