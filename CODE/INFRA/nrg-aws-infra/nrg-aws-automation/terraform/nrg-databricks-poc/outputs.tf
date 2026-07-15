####################
# Project Name
####################
output "project_name" {
  description = "The name of the project, defined in locals"
  value       = local.project
}

####################
# VPC Security Group outputs
####################
output "app_security_group" {
  description = "The id of the App security group"
  value       = aws_security_group.databricks_app_sg.id
}

####################
# VPC Subnet outputs
# 
# Note: from infrastructure workspace: infrastructure-nrg-datalake-dev
####################
output "app_subnets" {
  description = "Map of Databricks App subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.nrg_datalake_sandbox_infrastructure_workspace.outputs.app_subnets
}
