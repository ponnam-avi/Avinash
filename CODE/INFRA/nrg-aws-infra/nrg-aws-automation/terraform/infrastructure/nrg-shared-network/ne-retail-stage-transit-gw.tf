####################
# Get Terraform State from infrastructure-ne-retail-stage Workspace
####################
data "terraform_remote_state" "infrastructure_ne_retail_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-ne-retail-stage"
    }
  }
}

####################
## Create Transit Gateway Resource Share Principal Association for ne_retail_stage account
####################
resource "aws_ram_principal_association" "ne_retail_stage_tgw" {
  principal          = local.aws_account_id.ne_retail_stage
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
resource "time_sleep" "ne_retail_stage_ram_resource_propagation" {
  create_duration = "90s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

####################
## Configure Transit Gateway in ne_retail_stage account
##
## Note: 
##       This uses the provider alias "ne_retail_stage" declared in provider.tf to manage resources in the ne_retail_stage account
##       In addition, there is a dependency on the ne-retail-stage infrastructure workspace (infrastructure-ne-retail-stage)
##
####################
module "setup_transit_gateway_ne_retail_stage" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.ne_retail_stage
  }

  common_tags                = local.common_tags
  common_name_prefix         = "ne-retail-stage"
  tgw_id                     = time_sleep.ne_retail_stage_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_ne_retail_stage.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_ne_retail_stage.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_ne_retail_stage.outputs.transit_gateway_subnets["us-east-1a"],
    data.terraform_remote_state.infrastructure_ne_retail_stage.outputs.transit_gateway_subnets["us-east-1b"]
  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
####################
# resource "aws_ec2_transit_gateway_route" "ne_retail_stage_rt_to_vpc" {
#   destination_cidr_block         = data.terraform_remote_state.infrastructure_ne_retail_stage.outputs.vpc_cidr_block
#   transit_gateway_attachment_id  = module.setup_transit_gateway_ne_retail_stage.tgw_attachment_id
#   transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
# }

####################
## Create Static Route back to NE-Retail-Stage VPC from DCX in Shared Service DCX Route Table
####################
resource "aws_ec2_transit_gateway_route" "ne_retail_stage_rt_from_dcx" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_ne_retail_stage.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_ne_retail_stage.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_dcx_route_table.id
}

####################
## Create Transit Gateway Routing Table for ne-retail-stage VPC
####################
resource "aws_ec2_transit_gateway_route_table" "ne_retail_stage_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-ne-retail-stage-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the ne_retail_stage VPC Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "ne_retail_stage_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_ne_retail_stage.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.ne_retail_stage_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from ne-retail-stage VPC via VPN Tunnel
####################
# resource "aws_ec2_transit_gateway_route" "ne_retail_stage_rt_to_vpn" {
#   destination_cidr_block         = "0.0.0.0/0"
#   transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
#   transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.ne_retail_stage_vpc_route_table.id
# }

####################
## Create Static Route back to On-Premise Network from NE-Retail-Stage VPC via Direct Connect
####################
resource "aws_ec2_transit_gateway_route" "ne_retail_stage_rt_to_dcx" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_dx_gateway_attachment.tga_dcx.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.ne_retail_stage_vpc_route_table.id
}
