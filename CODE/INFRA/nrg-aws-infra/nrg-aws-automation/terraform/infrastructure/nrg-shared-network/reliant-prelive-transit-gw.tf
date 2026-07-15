####################
# Get Terraform State from infrastructure-reliant-prelive Workspace
####################
data "terraform_remote_state" "infrastructure_reliant_prelive" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-reliant-prelive"
    }
  }
}

####################
## Create Resource Share Principal Association for Reliant Prelive account
####################
resource "aws_ram_principal_association" "reliant_prelive_tgw" {
  principal          = local.aws_account_id.reliant_prelive
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
resource "time_sleep" "reliant_prelive_ram_resource_propagation" {
  create_duration = "90s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

####################
## Configure Transit Gateway in reliant_prelive account
##
## Note: 
##       This uses the provider alias "reliant_prelive" declared in provider.tf to manage resources in the reliant_prelive account
##       In addition, there is a dependency on the reliant-prelive infrastructure workspace (infrastructure-reliant-prelive)
##
####################
module "setup_transit_gateway_reliant_prelive" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.reliant_prelive
  }

  common_tags                = local.common_tags
  common_name_prefix         = "reliant-prelive"
  tgw_id                     = time_sleep.reliant_prelive_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_reliant_prelive.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_reliant_prelive.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_reliant_prelive.outputs.transit_gateway_subnets["us-east-1a"],
    data.terraform_remote_state.infrastructure_reliant_prelive.outputs.transit_gateway_subnets["us-east-1b"],
    data.terraform_remote_state.infrastructure_reliant_prelive.outputs.transit_gateway_subnets["us-east-1c"],
    data.terraform_remote_state.infrastructure_reliant_prelive.outputs.transit_gateway_subnets["us-east-1d"]
  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
####################
resource "aws_ec2_transit_gateway_route" "reliant_prelive_rt_to_vpc" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_reliant_prelive.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_reliant_prelive.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
}

####################
## Create Transit Gateway Routing Table for Reliant-Prelive VPC
####################
resource "aws_ec2_transit_gateway_route_table" "reliant_prelive_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-reliant-prelive-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the Reliant Prelive VPC Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "reliant_prelive_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_reliant_prelive.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.reliant_prelive_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from Reliant-Prelive VPC via VPN Tunnel
####################
resource "aws_ec2_transit_gateway_route" "reliant_prelive_rt_to_vpn" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.reliant_prelive_vpc_route_table.id
}
