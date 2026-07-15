##
# This is the default provider to the cloudops-testing account.
# Use profile aliases for each account to connect into and manage resources in that account
##
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.cloudops_testing]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.cloudops_testing}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
}

#####################
# cloudops-testing-spoke
#####################
provider "aws" {
  region              = local.aws_region
  #access_key          = var.aws_access_key_id_stage
  #secret_key          = var.aws_secret_access_key_stage
  allowed_account_ids = [local.aws_account_id.cloudops_testing_spoke]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.cloudops_testing_spoke}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
  alias = "cloudops_test_spoke"
}