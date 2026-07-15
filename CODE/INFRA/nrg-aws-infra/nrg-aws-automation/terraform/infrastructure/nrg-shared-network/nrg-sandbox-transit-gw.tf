####################
# Get Terraform State from infrastructure-nrg-sandbox Workspace
####################
data "terraform_remote_state" "infrastructure_nrg_sandbox" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-sandbox"
    }
  }
}

####################
## Create Resource Share Principal Association for NRG Sandbox account
####################
resource "aws_ram_principal_association" "nrg_sandbox_tgw" {
  principal          = local.aws_account_id.nrg_sandbox
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
resource "time_sleep" "nrg_sandbox_ram_resource_propagation" {
  create_duration = "90s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

####################
## Configure Transit Gateway in nrg_sandbox account
##
## Note: 
##       This uses the provider alias "nrg_sandbox" declared in provider.tf to manage resources in the nrg_sandbox account
##       In addition, there is a dependency on the nrg-sandbox infrastructure workspace (infrastructure-nrg-sandbox)
##
####################
module "setup_transit_gateway_nrg_sandbox" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.nrg_sandbox
  }

  common_tags                = local.common_tags
  common_name_prefix         = "nrg-sandbox"
  tgw_id                     = time_sleep.nrg_sandbox_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_nrg_sandbox.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_nrg_sandbox.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_nrg_sandbox.outputs.transit_gateway_subnets["us-east-1a"],
    data.terraform_remote_state.infrastructure_nrg_sandbox.outputs.transit_gateway_subnets["us-east-1b"],
    data.terraform_remote_state.infrastructure_nrg_sandbox.outputs.transit_gateway_subnets["us-east-1c"],
    data.terraform_remote_state.infrastructure_nrg_sandbox.outputs.transit_gateway_subnets["us-east-1d"]
  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
####################
# resource "aws_ec2_transit_gateway_route" "nrg_sandbox_rt_to_vpc" {
#   destination_cidr_block         = data.terraform_remote_state.infrastructure_nrg_sandbox.outputs.vpc_cidr_block
#   transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_sandbox.tgw_attachment_id
#   transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
# }

####################
## Create Static Route back to NRG-Sandbox VPC from DCX in Shared Service DCX Route Table
####################
resource "aws_ec2_transit_gateway_route" "nrg_sandbox_rt_from_dcx" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_nrg_sandbox.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_sandbox.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_dcx_route_table.id
}

####################
## Create Transit Gateway Routing Table for NRG-Sandbox VPC
####################
resource "aws_ec2_transit_gateway_route_table" "nrg_sandbox_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-nrg-sandbox-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the NRG Sandbox VPC Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "nrg_sandbox_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_sandbox.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_sandbox_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from NRG-Sandbox VPC via VPN Tunnel
####################
# resource "aws_ec2_transit_gateway_route" "nrg_sandbox_rt_to_vpn" {
#   destination_cidr_block         = "0.0.0.0/0"
#   transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
#   transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_sandbox_vpc_route_table.id
# }

####################
## Create Static Route back to On-Premise Network from NRG-Sandbox VPC via Direct Connect
####################
resource "aws_ec2_transit_gateway_route" "nrg_sandbox_rt_to_dcx" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_dx_gateway_attachment.tga_dcx.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_sandbox_vpc_route_table.id
}
