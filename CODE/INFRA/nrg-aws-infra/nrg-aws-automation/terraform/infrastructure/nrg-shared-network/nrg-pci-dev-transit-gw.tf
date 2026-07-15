####################
# Get Terraform State from infrastructure-nrg-pci-dev Workspace
####################
data "terraform_remote_state" "infrastructure_nrg_pci_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-pci-dev"
    }
  }
}

####################
## Create Resource Share Principal Association for NRG PCI dev account
####################
resource "aws_ram_principal_association" "nrg_pci_dev_tgw" {
  principal          = local.aws_account_id.nrg_pci_dev
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

# AWS resources shared via Resource Access Manager can take a few seconds to
# propagate across AWS accounts after RAM returns a successful association.
resource "time_sleep" "nrg_pci_dev_ram_resource_propagation" {
  create_duration = "120s"

  triggers = {
    # This sets up a proper dependency on the RAM association
    tgw_id = aws_ec2_transit_gateway.tgw.id
  }
}

####################
## Configure Transit Gateway in nrg_pci_dev account
##
## Note: 
##       This uses the provider alias "nrg_pci_dev" declared in provider.tf to manage resources in the nrg_pci_dev account
##       In addition, there is a dependency on the nrg-pci-dev infrastructure workspace (infrastructure-nrg-pci-dev)
##
####################
module "setup_transit_gateway_nrg_pci_dev" {
  source = "./modules/setup-transit-gateway"
  providers = {
    aws = aws.nrg_pci_dev
  }

  common_tags                = local.common_tags
  common_name_prefix         = "nrg-pci-dev"
  tgw_id                     = time_sleep.nrg_pci_dev_ram_resource_propagation.triggers["tgw_id"]
  vpc_id                     = data.terraform_remote_state.infrastructure_nrg_pci_dev.outputs.vpc_id
  vpc_default_route_table_id = data.terraform_remote_state.infrastructure_nrg_pci_dev.outputs.vpc_default_route_table_id
  transit_gateway_subnets = [
    data.terraform_remote_state.infrastructure_nrg_pci_dev.outputs.transit_gateway_subnets["us-east-1a"],
    data.terraform_remote_state.infrastructure_nrg_pci_dev.outputs.transit_gateway_subnets["us-east-1b"],
    data.terraform_remote_state.infrastructure_nrg_pci_dev.outputs.transit_gateway_subnets["us-east-1c"],
    data.terraform_remote_state.infrastructure_nrg_pci_dev.outputs.transit_gateway_subnets["us-east-1d"]
  ]
}

####################
## Create Static Route back to VPC from VPN in Shared Service Route Table
####################
resource "aws_ec2_transit_gateway_route" "nrg_pci_dev_rt_to_vpc" {
  destination_cidr_block         = data.terraform_remote_state.infrastructure_nrg_pci_dev.outputs.vpc_cidr_block
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_pci_dev.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
}

####################
## Create Transit Gateway Routing Table for NRG PCI dev VPC
####################
resource "aws_ec2_transit_gateway_route_table" "nrg_pci_dev_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-nrg-pci-dev-vpc-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to the NRG PCI dev VPC Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "nrg_pci_dev_tg_route_assoc" {
  transit_gateway_attachment_id  = module.setup_transit_gateway_nrg_pci_dev.tgw_attachment_id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_pci_dev_vpc_route_table.id
}

####################
## Create Static Route back to On-Premise Network from NRG PCI dev VPC via VPN Tunnel
####################
resource "aws_ec2_transit_gateway_route" "nrg_pci_dev_rt_to_vpn" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_pci_dev_vpc_route_table.id
}
