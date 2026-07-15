####################
# Get Terraform State from infrastructure-ee-stage Workspace
####################
data "terraform_remote_state" "infrastructure_ee_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-ee-stage"
    }
  }
}

####################
## Create Resource Share Principal Association for EE Stage account
####################
resource "aws_ram_principal_association" "ee_stage_tgw" {
  principal          = local.aws_account_id.ee_stage
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
resource "time_sleep" "ee_stage_ram_resource_propagation" {
  create_duration = "120s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

####################
## Configure Transit Gateway in ee_stage account
##
## Note: 
##       This uses the provider alias "ee_stage" declared in provider.tf to manage resources in the ee_stage account
##       In addition, there is a dependency on the ee-stage infrastructure workspace (infrastructure-ee-stage)
##
####################
module "setup_transit_gateway_ee_stage" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.ee_stage
  }

  common_tags                = local.common_tags
  common_name_prefix         = "ee-stage"
  tgw_id                     = time_sleep.ee_stage_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_ee_stage.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_ee_stage.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_ee_stage.outputs.transit_gateway_subnets["us-east-1a"],
    data.terraform_remote_state.infrastructure_ee_stage.outputs.transit_gateway_subnets["us-east-1b"],
    data.terraform_remote_state.infrastructure_ee_stage.outputs.transit_gateway_subnets["us-east-1c"],
    data.terraform_remote_state.infrastructure_ee_stage.outputs.transit_gateway_subnets["us-east-1d"]
  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
####################
resource "aws_ec2_transit_gateway_route" "ee_stage_rt_to_vpc" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_ee_stage.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_ee_stage.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
}

####################
## Create Transit Gateway Routing Table for EE Stage VPC
####################
resource "aws_ec2_transit_gateway_route_table" "ee_stage_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-ee-stage-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the EE Stage VPC Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "ee_stage_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_ee_stage.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.ee_stage_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from EE Stage VPC via VPN Tunnel
####################
resource "aws_ec2_transit_gateway_route" "ee_stage_rt_to_vpn" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.ee_stage_vpc_route_table.id
}
