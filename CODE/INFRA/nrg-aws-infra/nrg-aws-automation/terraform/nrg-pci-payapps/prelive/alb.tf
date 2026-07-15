# resource "aws_lb" "pci_prelive" {
#   name               = "${local.ccoe_naming_standards.site}-alb-${local.environment}-${local.brand}-payapps"
#   internal           = false
#   load_balancer_type = "application"
#   security_groups    = [data.terraform_remote_state.pci_prelive_infrastructure_workspace.outputs.vpc_default_security_group_id]
#   subnets            = [data.terraform_remote_state.pci_prelive_infrastructure_workspace.outputs.public_dmz_subnets["us-east-1a"],data.terraform_remote_state.pci_prelive_infrastructure_workspace.outputs.public_dmz_subnets["us-east-1b"],data.terraform_remote_state.pci_prelive_infrastructure_workspace.outputs.public_dmz_subnets["us-east-1c"],data.terraform_remote_state.pci_prelive_infrastructure_workspace.outputs.public_dmz_subnets["us-east-1d"]]

#   enable_deletion_protection = true

# tags = merge(local.common_tags, {
#         Name           = "${local.common_name_prefix}-alb"
#         OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-alb"
#     })
  
# }