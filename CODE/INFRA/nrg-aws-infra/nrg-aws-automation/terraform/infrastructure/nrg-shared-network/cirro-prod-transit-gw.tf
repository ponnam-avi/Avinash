####################
# Get Terraform State from infrastructure-cirro-prod Workspace
####################
data "terraform_remote_state" "infrastructure_cirro_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-cirro-prod"
    }
  }
}

####################
## Create Resource Share Principal Association for Prod account
####################
resource "aws_ram_principal_association" "cirro_prod_tgw" {
  principal          = local.aws_account_id.cirro_prod
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
resource "time_sleep" "cirro_prod_ram_resource_propagation" {
  create_duration = "120s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

#####################
## Configure Transit Gateway in cirro_prod account
##
## Note: 
##       This uses the provider alias "cirro_prod" declared in provider.tf to manage resources in the cirro_prod account
##       In addition, there is a dependency on the cirro-prod infrastructure workspace (infrastructure-cirro-prod)
##
#####################
module "setup_transit_gateway_cirro_prod" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.cirro_prod
  }

  common_tags                = local.common_tags
  common_name_prefix         = "cirro-prod"
  tgw_id                     = time_sleep.cirro_prod_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_cirro_prod.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_cirro_prod.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_cirro_prod.outputs.transit_gateway_subnets["us-east-1a"],
    data.terraform_remote_state.infrastructure_cirro_prod.outputs.transit_gateway_subnets["us-east-1b"],
    data.terraform_remote_state.infrastructure_cirro_prod.outputs.transit_gateway_subnets["us-east-1c"],
    data.terraform_remote_state.infrastructure_cirro_prod.outputs.transit_gateway_subnets["us-east-1d"]
  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
####################
resource "aws_ec2_transit_gateway_route" "cirro_prod_rt_to_vpc" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_cirro_prod.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_cirro_prod.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
}

####################
## Create Transit Gateway Routing Table for Cirro Prod VPC
####################
resource "aws_ec2_transit_gateway_route_table" "cirro_prod_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-cirro-prod-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the Cirro Prod VPC Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "cirro_prod_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_cirro_prod.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.cirro_prod_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from Cirro prod VPC via VPN Tunnel
####################
resource "aws_ec2_transit_gateway_route" "cirro_prod_rt_to_vpn" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.cirro_prod_vpc_route_table.id
}
#comment