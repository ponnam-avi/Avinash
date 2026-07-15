####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
####################
# Added this data source to get the Transit Gateway
data "terraform_remote_state" "infrastructure_nrg_shared_network_core" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}

####################
# Create VPC
####################
resource "aws_vpc" "homeprotection_stage_vpc" {
  cidr_block           = local.vpc_options.vpc_cidr_block
  instance_tenancy     = local.vpc_options.instance_tenancy
  enable_dns_support   = local.vpc_options.enable_dns_support
  enable_dns_hostnames = local.vpc_options.enable_dns_hostnames

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-vpc"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc"
    }
  )
}

####################
# Get handle to VPC Main Route Table to set name tag
####################
resource "aws_default_route_table" "homeprotection_stage_default" {
  default_route_table_id = aws_vpc.homeprotection_stage_vpc.default_route_table_id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-vpc-default-route-table"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-default-route-table"
    }
  )
}

####################
# Create route for on prem or other AWS account destined traffic
####################
resource "aws_route" "private172_route" {
  route_table_id            = aws_default_route_table.homeprotection_stage_default.id
  destination_cidr_block    = "172.16.0.0/12"
  transit_gateway_id        = data.terraform_remote_state.infrastructure_nrg_shared_network_core.outputs.transit_gateway
}

resource "aws_route" "private192_route" {
  route_table_id            = aws_default_route_table.homeprotection_stage_default.id
  destination_cidr_block    = "192.168.0.0/16"
  transit_gateway_id        = data.terraform_remote_state.infrastructure_nrg_shared_network_core.outputs.transit_gateway
}

####################
# Create Public Route Table for Internet access
####################
resource "aws_route_table" "homeprotection_stage_public_route_table" {
  vpc_id = aws_vpc.homeprotection_stage_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-vpc-public-route-table"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-public-route-table"
    }
  )
}

####################
# Create Public Route Table Subnet Associations
####################
resource "aws_route_table_association" "nrgp_hpwl_public_rt_subnet_associations" {
  for_each       = aws_subnet.nrgp_hpwl_public
  subnet_id      = each.value.id
  route_table_id = aws_route_table.homeprotection_stage_public_route_table.id
}

####################
# Create Route to Internet in Public Route Table
####################
resource "aws_route" "nrgp_hpwl_internet_route" {
  route_table_id         = aws_route_table.homeprotection_stage_public_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.internet_gateway.id
}

####################
# Create Private Subnets Route Tables
####################
resource "aws_route_table" "homeprotection_stage_private_route_table" {
  for_each = aws_subnet.nrgp_hpwl_lambda
  vpc_id = aws_vpc.homeprotection_stage_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-vpc-private-route-table-${each.key}"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-private-route-table-${each.key}"
    }
  )
}

####################
# Create Private Route Table Lambda Subnet Associations
####################
resource "aws_route_table_association" "nrgp_hpwl_lambda_rt_subnet_associations" {
  for_each  = aws_subnet.nrgp_hpwl_lambda

  subnet_id      = aws_subnet.nrgp_hpwl_lambda[each.key].id
  route_table_id = aws_route_table.homeprotection_stage_private_route_table[each.key].id
}

####################
# Create Private Route Table ECS Subnet Associations
####################
resource "aws_route_table_association" "nrgp_hpwl_ecs_rt_subnet_associations" {
  for_each  = aws_subnet.nrgp_hpwl_ecs
  subnet_id      = aws_subnet.nrgp_hpwl_ecs[each.key].id
  route_table_id = aws_route_table.homeprotection_stage_private_route_table[each.key].id
}

####################
# Create Private Route Table Internet Route
####################
resource "aws_route" "private_internet_route" {
  for_each                  = aws_subnet.nrgp_hpwl_lambda
  route_table_id            = aws_route_table.homeprotection_stage_private_route_table[each.key].id
  destination_cidr_block    = "0.0.0.0/0"
  nat_gateway_id            = aws_nat_gateway.nat_gw[each.key].id
}

####################
# Create Private Route Table Route for on prem
####################
resource "aws_route" "private_10_route" {
  for_each                  = aws_subnet.nrgp_hpwl_lambda
  route_table_id            = aws_route_table.homeprotection_stage_private_route_table[each.key].id
  destination_cidr_block    = "10.0.0.0/8"
  transit_gateway_id        = data.terraform_remote_state.infrastructure_nrg_shared_network_core.outputs.transit_gateway
}

####################
# Create Private Route Table Route for on prem
####################
resource "aws_route" "private_172_route" {
  for_each                  = aws_subnet.nrgp_hpwl_lambda
  route_table_id            = aws_route_table.homeprotection_stage_private_route_table[each.key].id
  destination_cidr_block    = "172.16.0.0/12"
  transit_gateway_id        = data.terraform_remote_state.infrastructure_nrg_shared_network_core.outputs.transit_gateway
}

####################
# Create Private Route Table Route for on prem
####################
resource "aws_route" "private_192_route" {
  for_each                  = aws_subnet.nrgp_hpwl_lambda
  route_table_id            = aws_route_table.homeprotection_stage_private_route_table[each.key].id
  destination_cidr_block    = "192.168.0.0/16"
  transit_gateway_id        = data.terraform_remote_state.infrastructure_nrg_shared_network_core.outputs.transit_gateway
}

####################
# Create Transit Gateway subnets
####################
resource "aws_subnet" "transit_gateway" {
  for_each = local.core_network_subnets.transit_gateway

  vpc_id            = aws_vpc.homeprotection_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-transit-gateway-${each.key}"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-transit-gateway-${each.key}"
    }
  )
}

####################
# Create Internet Gateway for Internet Access
####################
resource "aws_internet_gateway" "internet_gateway" {
  vpc_id = aws_vpc.homeprotection_stage_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-internet-gateway"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-internet-gateway"
    }
  )
}

####################
# Create Elastic IP
####################
resource "aws_eip" "eip" {
  for_each = aws_subnet.nrgp_hpwl_public
  vpc      = true

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-eip"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-eip"
    }
  )

  # Best practice is to have the IGW created first
  depends_on = [aws_internet_gateway.internet_gateway]
}

####################
# Create NAT Gateways in both Public Subnets/AZs
####################
resource "aws_nat_gateway" "nat_gw" {
  for_each      = aws_subnet.nrgp_hpwl_public
  allocation_id = aws_eip.eip[each.key].id
  subnet_id     = each.value.id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-nat-gw"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nat-gw"
    }
  )
}
