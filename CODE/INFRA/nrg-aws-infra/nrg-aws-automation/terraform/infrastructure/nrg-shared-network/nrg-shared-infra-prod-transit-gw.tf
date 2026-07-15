####################
# Get Terraform State from infrastructure-nrg-shared-infra-prod Workspace
####################
data "terraform_remote_state" "infrastructure_nrg_shared_infra_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-infra-prod"
    }
  }
}

####################
## Create Resource Share Principal Association for nrg-shared-infra Prod account
####################
resource "aws_ram_principal_association" "nrg_shared_infra_prod_tgw" {
  principal          = local.aws_account_id.nrg_shared_infra_prod
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
resource "time_sleep" "nrg_shared_infra_prod_ram_resource_propagation" {
  create_duration = "120s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

####################
## Configure Transit Gateway in nrg-shared-infra-prod account
##
## Note: 
##       This uses the provider alias "nrg-shared-infra-prod" declared in provider.tf to manage resources in the nrg-shared-infra-prod account
##       In addition, there is a dependency on the nrg_shared_infra-prod infrastructure workspace (infrastructure-nrg-shared-infra-prod)
##
####################
module "setup_transit_gateway_nrg_shared_infra_prod" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.nrg_shared_infra_prod
  }

  common_tags                = local.common_tags
  common_name_prefix         = "nrg-shared-infra-prod"
  tgw_id                     = time_sleep.nrg_shared_infra_prod_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_nrg_shared_infra_prod.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_nrg_shared_infra_prod.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_nrg_shared_infra_prod.outputs.transit_gateway_subnets["us-east-1a"],
    data.terraform_remote_state.infrastructure_nrg_shared_infra_prod.outputs.transit_gateway_subnets["us-east-1b"],

  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
####################
resource "aws_ec2_transit_gateway_route" "nrg_shared_infra_prod_rt_to_vpc" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_nrg_shared_infra_prod.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_shared_infra_prod.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
}

####################
## Create Transit Gateway Routing Table for nrg-shared-infra Prod VPC
####################
resource "aws_ec2_transit_gateway_route_table" "nrg_shared_infra_prod_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-nrg-shared-infra-prod-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the nrg-shared-infra Prod VPC Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "nrg_shared_infra_prod_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_shared_infra_prod.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_shared_infra_prod_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from nrg-shared-infra Prod VPC via VPN Tunnel
####################
resource "aws_ec2_transit_gateway_route" "nrg_shared_infra_prod_rt_to_vpn" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_shared_infra_prod_vpc_route_table.id
}
#comment