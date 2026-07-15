####################
# Create VPC
####################
resource "aws_vpc" "nrg_prelive_vpc" {
  cidr_block           = local.vpc_options.vpc_cidr_block
  instance_tenancy     = local.vpc_options.instance_tenancy
  enable_dns_support   = local.vpc_options.enable_dns_support
  enable_dns_hostnames = local.vpc_options.enable_dns_hostnames

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc"
      OWResourceName = "${local.common_name_prefix}-vpc"
    }
  )
}

####################
# Get handle to VPC Main Route Table to set name tag
####################
resource "aws_default_route_table" "nrg_prelive_default" {
  default_route_table_id = aws_vpc.nrg_prelive_vpc.default_route_table_id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-default-route-table"
      OWResourceName = "${local.common_name_prefix}-vpc-default-route-table"
    }
  )
}

####################
# Create Internet Gateway
####################
resource "aws_internet_gateway" "nrg_prelive_igw" {
  vpc_id = aws_vpc.nrg_prelive_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-internet-gateway"
      OWResourceName = "${local.common_name_prefix}-internet-gateway"
    }
  )
}

####################
# Create Transit Gateway subnets
####################
resource "aws_subnet" "transit_gateway" {
  for_each = local.core_network_subnets.transit_gateway

  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-transit-gateway-${each.key}"
      OWResourceName = "${local.common_name_prefix}-transit-gateway-${each.key}"
    }
  )
}
