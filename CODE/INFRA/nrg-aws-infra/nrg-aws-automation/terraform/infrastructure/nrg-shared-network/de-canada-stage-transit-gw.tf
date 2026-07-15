####################
# Get Terraform State from infrastructure-de-canada-stage Workspace
####################
data "terraform_remote_state" "infrastructure_de_canada_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-de-canada-stage"
    }
  }
}

####################
## Create Resource Share Principal Association for De-canada Stage account
####################
resource "aws_ram_principal_association" "de_canada_stage_tgw" {
  principal          = local.aws_account_id.de_canada_stage
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
resource "time_sleep" "de_canada_stage_ram_resource_propagation" {
  create_duration = "120s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

####################
## Configure Transit Gateway in de_canada_stage account
##
## Note: 
##       This uses the provider alias "de_canada_stage" declared in provider.tf to manage resources in the de_canada_stage account
##       In addition, there is a dependency on the de-canada-stage infrastructure workspace (infrastructure-de-canada-stage)
##
####################
module "setup_transit_gateway_de_canada_stage" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.de_canada_stage
  }

  common_tags                = local.common_tags
  common_name_prefix         = "de-canada-stage"
  tgw_id                     = time_sleep.de_canada_stage_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_de_canada_stage.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_de_canada_stage.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_de_canada_stage.outputs.transit_gateway_subnets["us-east-1a"],
    data.terraform_remote_state.infrastructure_de_canada_stage.outputs.transit_gateway_subnets["us-east-1b"],
    data.terraform_remote_state.infrastructure_de_canada_stage.outputs.transit_gateway_subnets["us-east-1c"],
    data.terraform_remote_state.infrastructure_de_canada_stage.outputs.transit_gateway_subnets["us-east-1d"]
  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
####################
resource "aws_ec2_transit_gateway_route" "de_canada_stage_rt_to_vpc" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_de_canada_stage.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_de_canada_stage.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
}

####################
## Create Transit Gateway Routing Table for De-canada Stage VPC
####################
resource "aws_ec2_transit_gateway_route_table" "de_canada_stage_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-de-canada-stage-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the De-canada Stage VPC Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "de_canada_stage_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_de_canada_stage.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.de_canada_stage_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from De-canada Stage VPC via VPN Tunnel
####################
resource "aws_ec2_transit_gateway_route" "de_canada_stage_rt_to_vpn" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.de_canada_stage_vpc_route_table.id
}
#comment