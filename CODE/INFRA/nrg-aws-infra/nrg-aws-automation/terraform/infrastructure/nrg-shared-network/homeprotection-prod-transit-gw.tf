####################
# Get Terraform State from infrastructure-homeprotection-prod Workspace
####################
data "terraform_remote_state" "infrastructure_homeprotection_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-homeprotection-prod"
    }
  }
}

####################
## Create Resource Share Principal Association for Homeprotection Prod account
####################
resource "aws_ram_principal_association" "homeprotection_prod_tgw" {
  principal          = local.aws_account_id.homeprotection_prod
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
resource "time_sleep" "homeprotection_prod_ram_resource_propagation" {
  create_duration = "120s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

####################
## Configure Transit Gateway in homeprotection_prod account
##
## Note: 
##       This uses the provider alias "homeprotection_prod" declared in provider.tf to manage resources in the homeprotection_prod account
##       In addition, there is a dependency on the homeprotection-prod infrastructure workspace (infrastructure-homeprotection-prod)
##
####################
module "setup_transit_gateway_homeprotection_prod" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.homeprotection_prod
  }

  common_tags                = local.common_tags
  common_name_prefix         = "homeprotection-prod"
  tgw_id                     = time_sleep.homeprotection_prod_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_homeprotection_prod.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_homeprotection_prod.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_homeprotection_prod.outputs.transit_gateway_subnets["us-east-1a"],
  #  data.terraform_remote_state.infrastructure_homeprotection_prod.outputs.transit_gateway_subnets["us-east-1b"],
  #  data.terraform_remote_state.infrastructure_homeprotection_prod.outputs.transit_gateway_subnets["us-east-1c"]
  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
####################
resource "aws_ec2_transit_gateway_route" "homeprotection_prod_rt_to_vpc" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_homeprotection_prod.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_homeprotection_prod.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_dcx_route_table.id
}

####################
## Create Transit Gateway Routing Table for Homeprotection Prod VPC
####################
resource "aws_ec2_transit_gateway_route_table" "homeprotection_prod_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-homeprotection-prod-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the Homeprotection Prod VPC Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "homeprotection_prod_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_homeprotection_prod.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.homeprotection_prod_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from homeprotection prod VPC via Direct Connect
####################
resource "aws_ec2_transit_gateway_route" "homeprotection_prod_rt_to_dcx" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_dx_gateway_attachment.tga_dcx.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.homeprotection_prod_vpc_route_table.id
}