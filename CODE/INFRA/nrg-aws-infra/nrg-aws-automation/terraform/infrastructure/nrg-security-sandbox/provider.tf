#provider "aws" {
#  region              = local.aws_region
#  allowed_account_ids = [var.aws_account_id]
#  assume_role {
#    role_arn     = local.provider_role_arn
#    session_name = local.session_name
#  }
#}


####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_security_sandbox]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_security_sandbox}:role/TFC-Dev"
    session_name = "svc-terraform-cloud"
  }
}