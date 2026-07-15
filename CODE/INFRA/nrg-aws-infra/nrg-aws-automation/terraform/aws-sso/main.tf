####################
# Main provider to connect to master account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.master]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.master}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get ARNs and Identity Store IDs of Single Sign-On (SSO) Instances used to create SSO Permission Sets and Policies
####################
data "aws_ssoadmin_instances" "nrgdigital_sso" {}
