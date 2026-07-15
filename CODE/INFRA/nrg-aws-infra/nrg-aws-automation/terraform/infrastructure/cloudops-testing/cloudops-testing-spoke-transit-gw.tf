####################
# Get Terraform State from infrastructure-cloudops-testing-spoke Workspace
# TODO: Replace account name for e,g: nrg_terraform_dev in the following. Make note of hyphen vs underscore .
####################
data "terraform_remote_state" "infrastructure_cloudops_testing_spoke" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-cloudops-testing-spoke"
    }
  }
}

####################
## Create Resource Share Principal Association for cloudops_testing_spoke account
## TODO: Replace account name for e,g: nrg_terraform_dev in the following. Make note of hyphen vs underscore.
####################
resource "aws_ram_principal_association" "cloudops_testing_spoke_tgw" {
  principal          = local.aws_account_id.cloudops_testing_spoke
  resource_share_arn = aws_ram_resource_share.cloudops_testing_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
# TODO: Replace account name for e,g: nrg_terraform_dev in the following. Make note of hyphen vs underscore.
resource "time_sleep" "cloudops_testing_spoke_ram_resource_propagation" {
  create_duration = "120s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

####################
## Configure Transit Gateway in cloudops_testing_spoke account
##
## Note: 
##       This uses the provider alias "cloudops_testing_spoke" declared in provider.tf to manage resources in the cloudops_testing_spoke account
##       In addition, there is a dependency on the cloudops_testing_spoke infrastructure workspace (infrastructure-cloudops-testing-spoke)
##  Find out where this one resides in AWS compared to other table.
## TODO: Replace account name for e,g: nrg_terraform_dev in the following. Make note of hyphen vs underscore.
## TODO: Remove extra availbility zones from transit gateway subnets if they don't apply.
####################
module "setup_transit_gateway_cloudops_testing_spoke" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.cloudops_test_spoke
  }

  common_tags                = local.common_tags
  common_name_prefix         = "cloudops-testing-spoke"
  tgw_id                     = time_sleep.cloudops_testing_spoke_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_cloudops_testing_spoke.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_cloudops_testing_spoke.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_cloudops_testing_spoke.outputs.transit_gateway_subnets["us-east-1a"],
  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
## TODO: Replace account name for e,g: nrg_terraform_dev in the following. Make note of hyphen vs underscore.
####################
resource "aws_ec2_transit_gateway_route" "cloudops_testing_spoke_rt_to_vpc" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_cloudops_testing_spoke.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_cloudops_testing_spoke.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
}

####################
## Create Transit Gateway Routing Table for cloudops_testing_spoke VPC
## FInd where this table resides ....
## TODO: Replace account name for e,g: nrg_terraform_dev in the following. Make note of hyphen vs underscore.
####################
resource "aws_ec2_transit_gateway_route_table" "cloudops_testing_spoke_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-cloudops-testing-spoke-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the cloudops_testing_spoke VPC Transit Gateway Attachment
## TODO: Replace account name for e,g: nrg_terraform_dev in the following. Make note of hyphen vs underscore.
####################
resource "aws_ec2_transit_gateway_route_table_association" "cloudops_testing_spoke_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_cloudops_testing_spoke.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.cloudops_testing_spoke_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from cloudops_testing_spoke VPC via VPN Tunnel
## TODO: Replace account name for e,g: nrg_terraform_dev in the following. Make note of hyphen vs underscore.
####################
resource "aws_ec2_transit_gateway_route" "cloudops_testing_spoke_rt_to_vpn" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.cloudops_testing_spoke_vpc_route_table.id
}
#comment