
####################
# NOTE:
#       The ADO service account has a dependency on the nrg-sap-finance Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from infrastructure-nrg-sap-finance Workspace
####################
data "terraform_remote_state" "nrg_sap_finance_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-sap-finance"
    }
  }
}

####################
# Get Terraform State from nrg-sap-finance Workspace
####################
# data "terraform_remote_state" "nrg_sap_finance_workspace" {
#   backend = "remote"
#   config = {
#     organization = "nrg-digital"
#     workspaces = {
#       name = "nrg-sap-finance"
#     }
#   }
# }

