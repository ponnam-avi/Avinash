####################
# Get Terraform State from infrastructure-nei-dev Workspace
####################
data "terraform_remote_state" "infrastructure_nei_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nei-dev"
    }
  }
}

####################
## Create Transit Gateway Resource Share Principal Association for NEI Dev account
####################
resource "aws_ram_principal_association" "nei_dev_tgw" {
  principal          = local.aws_account_id.nei_dev
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
resource "time_sleep" "nei_dev_ram_resource_propagation" {
  create_duration = "90s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

####################
## Configure Transit Gateway in nei_dev account
##
## Note: 
##       This uses the provider alias "nei_dev" declared in provider.tf to manage resources in the nei_dev account
##       In addition, there is a dependency on the nei-dev infrastructure workspace (infrastructure-nei-dev)
##
####################
module "setup_transit_gateway_nei_dev" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.nei_dev
  }

  common_tags                = local.common_tags
  common_name_prefix         = "nei-dev"
  tgw_id                     = time_sleep.nei_dev_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_nei_dev.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_nei_dev.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_nei_dev.outputs.transit_gateway_subnets["us-east-1a"],
    data.terraform_remote_state.infrastructure_nei_dev.outputs.transit_gateway_subnets["us-east-1b"],
    data.terraform_remote_state.infrastructure_nei_dev.outputs.transit_gateway_subnets["us-east-1c"],
    data.terraform_remote_state.infrastructure_nei_dev.outputs.transit_gateway_subnets["us-east-1d"]
  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
####################
# resource "aws_ec2_transit_gateway_route" "nei_dev_rt_to_vpc" {
#   destination_cidr_block         = data.terraform_remote_state.infrastructure_nei_dev.outputs.vpc_cidr_block
#   transit_gateway_attachment_id  = module.setup_transit_gateway_nei_dev.tgw_attachment_id
#   transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
# }

####################
## Create Static Route back to NEI-Dev VPC from DCX in Shared Service DCX Route Table
####################
resource "aws_ec2_transit_gateway_route" "nei_dev_rt_from_dcx" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_nei_dev.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_nei_dev.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_dcx_route_table.id
}

####################
## Create Transit Gateway Routing Table for NEI-Dev VPC
####################
resource "aws_ec2_transit_gateway_route_table" "nei_dev_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-nei-dev-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the NEI Dev VPC Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "nei_dev_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_nei_dev.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nei_dev_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from NEI-Dev VPC via VPN Tunnel
####################
# resource "aws_ec2_transit_gateway_route" "nei_dev_rt_to_vpn" {
#   destination_cidr_block         = "0.0.0.0/0"
#   transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
#   transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nei_dev_vpc_route_table.id
# }

####################
## Create Static Route back to On-Premise Network from NEI-Dev VPC via Direct Connect
####################
resource "aws_ec2_transit_gateway_route" "nei_dev_rt_to_dcx" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_dx_gateway_attachment.tga_dcx.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nei_dev_vpc_route_table.id
}
