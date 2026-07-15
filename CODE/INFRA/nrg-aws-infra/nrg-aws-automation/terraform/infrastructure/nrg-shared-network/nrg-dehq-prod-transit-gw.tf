
####################
# Get Terraform State from infrastructure-nrg-dehq-prod Workspace
####################
data "terraform_remote_state" "infrastructure_nrg_dehq_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-dehq-prod"
    }
  }
}

####################
## Create Transit Gateway Resource Share Principal Association for nrg_dehq_prod account
####################
resource "aws_ram_principal_association" "nrg_dehq_prod_tgw" {
  principal          = local.aws_account_id.nrg_dehq_prod
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
resource "time_sleep" "nrg_dehq_prod_ram_resource_propagation" {
  create_duration = "90s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}



####################
## Configure Transit Gateway in nrg_dehq_prod account
##
## Note: 
##       This uses the provider alias "nrg_dehq_prod" declared in provider.tf to manage resources in the nrg_dehq_prod account
##       In addition, there is a dependency on the nrg-dehq-prod infrastructure workspace (infrastructure-nrg-dehq-prod)
##
####################
module "setup_transit_gateway_nrg_dehq_prod" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.nrg_dehq_prod
  }

  common_tags                = local.common_tags
  common_name_prefix         = "nrg-dehq-prod"
  tgw_id                     = time_sleep.nrg_dehq_prod_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_nrg_dehq_prod.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_nrg_dehq_prod.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_nrg_dehq_prod.outputs.transit_gateway_subnets["us-east-1a"],
    data.terraform_remote_state.infrastructure_nrg_dehq_prod.outputs.transit_gateway_subnets["us-east-1b"],
    data.terraform_remote_state.infrastructure_nrg_dehq_prod.outputs.transit_gateway_subnets["us-east-1c"],
    data.terraform_remote_state.infrastructure_nrg_dehq_prod.outputs.transit_gateway_subnets["us-east-1d"],
    data.terraform_remote_state.infrastructure_nrg_dehq_prod.outputs.transit_gateway_subnets["us-east-1e"],
    data.terraform_remote_state.infrastructure_nrg_dehq_prod.outputs.transit_gateway_subnets["us-east-1f"]
  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
####################
resource "aws_ec2_transit_gateway_route" "nrg_dehq_prod_rt_to_vpc" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_nrg_dehq_prod.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_dehq_prod.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
}

####################
## Create Transit Gateway Routing Table for nrg-dehq-prod VPC
####################
resource "aws_ec2_transit_gateway_route_table" "nrg_dehq_prod_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-nrg-dehq-prod-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the nrg_dehq_prod VPC Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "nrg_dehq_prod_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_dehq_prod.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_dehq_prod_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from nrg-dehq-prod VPC via VPN Tunnel
####################
resource "aws_ec2_transit_gateway_route" "nrg_dehq_prod_rt_to_vpn" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_dehq_prod_vpc_route_table.id
}
