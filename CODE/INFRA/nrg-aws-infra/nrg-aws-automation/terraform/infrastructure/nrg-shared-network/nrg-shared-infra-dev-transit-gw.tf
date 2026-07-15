####################
# Get Terraform State from infrastructure-nrg-shared-infra-dev Workspace
####################
data "terraform_remote_state" "infrastructure_nrg_shared_infra_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-infra-dev"
    }
  }
}

####################
## Create Resource Share Principal Association for nrg-shared-infra Dev account
####################
resource "aws_ram_principal_association" "nrg_shared_infra_dev_tgw" {
  principal          = local.aws_account_id.nrg_shared_infra_dev
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
resource "time_sleep" "nrg_shared_infra_dev_ram_resource_propagation" {
  create_duration = "120s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

####################
## Configure Transit Gateway in nrg-shared-infra-dev account
##
## Note: 
##       This uses the provider alias "nrg-shared-infra-dev" declared in provider.tf to manage resources in the nrg-shared-infra-dev account
##       In addition, there is a dependency on the nrg-shared-infra-dev infrastructure workspace (infrastructure-nrg-shared-infra-dev)
##
####################
module "setup_transit_gateway_nrg_shared_infra_dev" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.nrg_shared_infra_dev
  }

  common_tags                = local.common_tags
  common_name_prefix         = "nrg_shared_infra-dev"
  tgw_id                     = time_sleep.nrg_shared_infra_dev_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_nrg_shared_infra_dev.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_nrg_shared_infra_dev.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_nrg_shared_infra_dev.outputs.transit_gateway_subnets["us-east-1a"],
    data.terraform_remote_state.infrastructure_nrg_shared_infra_dev.outputs.transit_gateway_subnets["us-east-1b"],

  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
####################
resource "aws_ec2_transit_gateway_route" "nrg_shared_infra_dev_rt_to_vpc" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_nrg_shared_infra_dev.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_shared_infra_dev.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
}

####################
## Create Transit Gateway Routing Table for nrg-shared-infra Dev VPC
####################
resource "aws_ec2_transit_gateway_route_table" "nrg_shared_infra_dev_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-nrg-shared-infra-dev-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the nrg-shared-infra Dev VPC Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "nrg_shared_infra_dev_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_shared_infra_dev.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_shared_infra_dev_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from nrg-shared-infra Dev VPC via VPN Tunnel
####################
resource "aws_ec2_transit_gateway_route" "nrg_shared_infra_dev_rt_to_vpn" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_shared_infra_dev_vpc_route_table.id
}
#comment