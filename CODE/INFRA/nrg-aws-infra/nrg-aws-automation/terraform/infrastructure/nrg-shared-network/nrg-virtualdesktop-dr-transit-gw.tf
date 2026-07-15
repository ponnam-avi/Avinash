####################
# Get Terraform State from infrastructure-nrg-virtualdesktop-dr Workspace
####################
data "terraform_remote_state" "infrastructure_nrg_virtualdesktop_dr" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-virtualdesktop-dr"
    }
  }
}

####################
## Create Transit Gateway Resource Share Principal Association for NRG Virtual Desktop DR account
####################
resource "aws_ram_principal_association" "nrg_virtualdesktop_dr_tgw" {
  principal          = local.aws_account_id.nrg_virtualdesktop_dr
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
resource "time_sleep" "nrg_virtualdesktop_dr_ram_resource_propagation" {
  create_duration = "90s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

####################
## Configure Transit Gateway in nrg_virtualdesktop_dr account
##
## Note: 
##       This uses the provider alias "nrg_virtualdesktop_dr" declared in provider.tf to manage resources in the nrg_virtualdesktop_dr account
##       In addition, there is a dependency on the nrg-virtualdesktop-dr infrastructure workspace (infrastructure-nrg-virtualdesktop-dr)
##
####################
module "setup_transit_gateway_nrg_virtualdesktop_dr" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.nrg_virtualdesktop_dr
  }

  common_tags                = local.common_tags
  common_name_prefix         = "nrg-virtualdesktop-dr"
  tgw_id                     = time_sleep.nrg_virtualdesktop_dr_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_nrg_virtualdesktop_dr.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_nrg_virtualdesktop_dr.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_nrg_virtualdesktop_dr.outputs.transit_gateway_subnets["us-east-1a"]
  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
####################
resource "aws_ec2_transit_gateway_route" "nrg_virtualdesktop_dr_rt_to_vpc" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_nrg_virtualdesktop_dr.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_virtualdesktop_dr.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
}

####################
## Create Transit Gateway Routing Table for nrg-virtualdesktop-dr VPC
####################
resource "aws_ec2_transit_gateway_route_table" "nrg_virtualdesktop_dr_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-nrg-virtualdesktop-dr-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the NRG Virtual Desktop DR VPC Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "nrg_virtualdesktop_dr_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_virtualdesktop_dr.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_virtualdesktop_dr_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from nrg-virtualdesktop-dr VPC via VPN Tunnel
####################
resource "aws_ec2_transit_gateway_route" "nrg_virtualdesktop_dr_rt_to_vpn" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_virtualdesktop_dr_vpc_route_table.id
}
