####################
# Create VPC
####################
resource "aws_vpc" "reliant_sandbox_vpc" {
  cidr_block           = local.vpc_options.vpc_cidr_block
  instance_tenancy     = local.vpc_options.instance_tenancy
  enable_dns_support   = local.vpc_options.enable_dns_support
  enable_dns_hostnames = local.vpc_options.enable_dns_hostnames

  tags = {
    Name        = "${local.brand}-${local.environment}-vpc"
    Environment = local.environment
    Application = "Core-Network"
    Account     = replace(local.account, "_", "-")
  }
}

####################
# Get handle to VPC Main Route Table to set name tag
####################
resource "aws_default_route_table" "reliant_sandbox_default" {
  default_route_table_id = aws_vpc.reliant_sandbox_vpc.default_route_table_id

  tags = {
    Name = "${local.brand}-${local.environment}-vpc-main-rtb"
  }
}

####################
# Create Core App subnets
####################
resource "aws_subnet" "core_app" {
  for_each = local.core_subnets.app

  vpc_id            = aws_vpc.reliant_sandbox_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = {
    Name        = "${local.brand}-${local.environment}-app-${each.key}"
    Environment = local.environment
    Application = "Core-Network"
    Account     = replace(local.account, "_", "-")
  }
}

####################
# Create Transit Gateway subnets
####################
resource "aws_subnet" "transit_gateway" {
  for_each = local.core_network_subnets.transit_gateway

  vpc_id            = aws_vpc.reliant_sandbox_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = {
    Name        = "${local.brand}-${local.environment}-transit-gateway-${each.key}"
    Environment = local.environment
    Application = "Core-Network"
    Account     = replace(local.account, "_", "-")
  }
}
