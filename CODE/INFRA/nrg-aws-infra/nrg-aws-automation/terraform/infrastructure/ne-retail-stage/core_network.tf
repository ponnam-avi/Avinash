####################
# Create VPC
####################
resource "aws_vpc" "ne_retail_stage_vpc" {
  cidr_block           = local.vpc_options.vpc_cidr_block
  instance_tenancy     = local.vpc_options.instance_tenancy
  enable_dns_support   = local.vpc_options.enable_dns_support
  enable_dns_hostnames = local.vpc_options.enable_dns_hostnames

  tags = merge(local.common_tags, {
    Name    = "${local.common_name_prefix}-vpc",
    flowlog = "all"
  })
}

####################
# Get handle to VPC Main Route Table to set name tag
####################
resource "aws_default_route_table" "ne_retail_stage_default" {
  default_route_table_id = aws_vpc.ne_retail_stage_vpc.default_route_table_id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc-default-route-table"
  })
}

####################
# Create Transit Gateway subnets
####################
resource "aws_subnet" "transit_gateway" {
  for_each = local.core_network_subnets.transit_gateway

  vpc_id            = aws_vpc.ne_retail_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name    = "${local.common_name_prefix}-transit-gateway-${each.key}",
    flowlog = "all"
  })
}
