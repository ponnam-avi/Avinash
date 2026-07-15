####################
# Initialize AWS provider
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_sandbox]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_sandbox}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Initialize Databricks provider in Multi-Workspace (MWS) mode to provision new workspaces
####################
provider "databricks" {
  alias    = "mws"
  host     = "https://accounts.cloud.databricks.com"
  username = local.databricks_credentials.username
  password = local.databricks_credentials.password
}