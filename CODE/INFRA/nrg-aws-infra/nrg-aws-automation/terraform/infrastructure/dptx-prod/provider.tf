provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [var.aws_account_id]
  assume_role {
    role_arn     = local.provider_role_arn
    session_name = local.session_name
    
  }
}
