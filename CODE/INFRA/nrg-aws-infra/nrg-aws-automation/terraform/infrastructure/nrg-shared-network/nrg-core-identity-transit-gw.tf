####################
# Get Terraform State from infrastructure-nrg-core_identity Workspace
####################
data "terraform_remote_state" "infrastructure_nrg_core_identity" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-core-identity"
    }
  }
}

####################
## Create Transit Gateway Resource Share Principal Association for NRG Core Identity account
####################
resource "aws_ram_principal_association" "nrg_core_identity_tgw" {
  principal          = local.aws_account_id.nrg_core_identity
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
resource "time_sleep" "nrg_core_identity_ram_resource_propagation" {
  create_duration = "90s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

####################
## Configure Transit Gateway in nrg_core_identity account
##
## Note: 
##       This uses the provider alias "nrg_core_identity" declared in provider.tf to manage resources in the nrg_core_identity account
##       In addition, there is a dependency on the nrg-core_identity infrastructure workspace (infrastructure-nrg-core_identity)
##
####################
module "setup_transit_gateway_nrg_core_identity" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.nrg_core_identity
  }

  common_tags                = local.common_tags
  common_name_prefix         = "nrg-core-identity"
  tgw_id                     = time_sleep.nrg_core_identity_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_nrg_core_identity.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_nrg_core_identity.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_nrg_core_identity.outputs.transit_gateway_subnets["us-east-1a"],
    data.terraform_remote_state.infrastructure_nrg_core_identity.outputs.transit_gateway_subnets["us-east-1b"]
  ]
}

# ####################
# ## Create Static Route back to VPC from VPN in Shared Service Route Table
# ####################
# resource "aws_ec2_transit_gateway_route" "nrg_core_identity_rt_to_vpc" {
#   destination_cidr_block         = data.terraform_remote_state.infrastructure_nrg_core_identity.outputs.vpc_cidr_block
#   transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_core_identity.tgw_attachment_id
#   transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
# }

####################
## Create Static Route back to core_identity VPC from DCX in Shared Service DCX Route Table
####################
resource "aws_ec2_transit_gateway_route" "nrg_core_identity_rt_from_dcx" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_nrg_core_identity.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_core_identity.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_dcx_route_table.id
}

####################
## Create Transit Gateway Routing Table for nrg-core_identity VPC
####################
resource "aws_ec2_transit_gateway_route_table" "nrg_core_identity_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-core-identity-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the NRG Core Identity VPC Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "nrg_core_identity_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_core_identity.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_core_identity_vpc_route_table.id
}

# ####################
# ## Create Static Route back to On-Premise Network from nrg-core_identity VPC via VPN Tunnel
# ####################
# resource "aws_ec2_transit_gateway_route" "nrg_core_identity_rt_to_vpn" {
#   destination_cidr_block         = "0.0.0.0/0"
#   transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
#   transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_core_identity_vpc_route_table.id
# }

####################
## Create Static Route back to On-Premise Network from core-identity VPC via Direct Connect
####################
resource "aws_ec2_transit_gateway_route" "nrg_core_identity_rt_to_dcx" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_dx_gateway_attachment.tga_dcx.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_core_identity_vpc_route_table.id
}
