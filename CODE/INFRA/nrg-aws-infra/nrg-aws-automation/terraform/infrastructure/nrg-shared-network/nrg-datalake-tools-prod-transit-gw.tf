####################
# Get Terraform State from infrastructure-datalake-tools-prod Workspace
# TODO: Replace account name for e,g: nrg_datalake_tools_prod in the following. Make note of hyphen vs underscore .
####################
data "terraform_remote_state" "infrastructure_nrg_datalake_tools_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-datalake-tools-prod"
    }
  }
}

####################
## Create Resource Share Principal Association for terraform prod account
## TODO: Replace account name for e,g: nrg_datalake_tools_prod in the following. Make note of hyphen vs underscore.
####################
resource "aws_ram_principal_association" "nrg_datalake_tools_prod_tgw" {
  principal          = local.aws_account_id.nrg_datalake_tools_prod
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
# TODO: Replace account name for e,g: nrg_datalake_tools_prod in the following. Make note of hyphen vs underscore.
resource "time_sleep" "nrg_datalake_tools_prod_ram_resource_propagation" {
  create_duration = "120s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

####################
## Configure Transit Gateway in nrg_datalake_tools_prod account
##
## Note: 
##       This uses the provider alias "nrg_datalake_tools_prod" declared in provider.tf to manage resources in the nrg_datalake_tools_prod account
##       In addition, there is a dependency on the datalake-tools-prod infrastructure workspace (infrastructure-datalake-tools-prod)
##  Find out where this one resides in AWS compared to other table.
## TODO: Replace account name for e,g: nrg_datalake_tools_prod in the following. Make note of hyphen vs underscore.
## TODO: Remove extra availbility zones from transit gateway subnets if they don't apply.
####################
module "setup_transit_gateway_nrg_datalake_tools_prod" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.nrg_datalake_tools_prod
  }

  common_tags                = local.common_tags
  common_name_prefix         = "nrg-datalake-tools-prod"
  tgw_id                     = time_sleep.nrg_datalake_tools_prod_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_nrg_datalake_tools_prod.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_nrg_datalake_tools_prod.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_nrg_datalake_tools_prod.outputs.transit_gateway_subnets["us-east-1a"],
    data.terraform_remote_state.infrastructure_nrg_datalake_tools_prod.outputs.transit_gateway_subnets["us-east-1b"]
  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
## TODO: Replace account name for e,g: nrg_datalake_tools_prod in the following. Make note of hyphen vs underscore.
####################
resource "aws_ec2_transit_gateway_route" "nrg_datalake_tools_prod_rt_to_vpc" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_nrg_datalake_tools_prod.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_datalake_tools_prod.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
}

####################
## Create Transit Gateway Routing Table for terraform prod VPC
## FInd where this table resides ....
## TODO: Replace account name for e,g: nrg_datalake_tools_prod in the following. Make note of hyphen vs underscore.
####################
resource "aws_ec2_transit_gateway_route_table" "nrg_datalake_tools_prod_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-datalake-tools-prod-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the terraform prod VPC Transit Gateway Attachment
## TODO: Replace account name for e,g: nrg_datalake_tools_prod in the following. Make note of hyphen vs underscore.
####################
resource "aws_ec2_transit_gateway_route_table_association" "nrg_datalake_tools_prod_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_datalake_tools_prod.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_datalake_tools_prod_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from terraform prod VPC via VPN Tunnel
## TODO: Replace account name for e,g: nrg_datalake_tools_prod in the following. Make note of hyphen vs underscore.
####################
resource "aws_ec2_transit_gateway_route" "nrg_datalake_tools_prod_rt_to_vpn" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_datalake_tools_prod_vpc_route_table.id
}
#comment