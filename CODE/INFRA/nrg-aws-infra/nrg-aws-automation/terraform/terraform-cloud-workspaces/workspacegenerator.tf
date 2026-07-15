####################
# Create Terraform Cloud Workspaces
####################

####################
# Create Terraform Cloud Workspaces
####################
module "nrg_workspace_generator" {
  source = "./modules/terraform-tfe-workspace-generator"

  workspace_list = local.workspaces
}
### Module to create new workspaces using the private module
module "workspace-generator" {

  source  = "app.terraform.io/nrg-digital/workspace-generator/tfe"
  version = "1.0.0"

  workspace_list = local.workspaces_new
  

}
