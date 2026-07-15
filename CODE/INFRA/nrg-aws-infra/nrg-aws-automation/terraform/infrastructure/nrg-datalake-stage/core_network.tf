####################
# Create VPC
####################
resource "aws_vpc" "nrg_datalake_stage" {
  cidr_block           = local.vpc_options.vpc_cidr_block
  instance_tenancy     = local.vpc_options.instance_tenancy
  enable_dns_support   = local.vpc_options.enable_dns_support
  enable_dns_hostnames = local.vpc_options.enable_dns_hostnames

  tags = merge(local.common_tags, {
    Name            = "${local.common_name_prefix}-vpc"
    OWResourceName  = "${local.common_name_prefix}-vpc"
  })
}

####################
# Get handle to VPC Main Route Table to set name tag
####################
resource "aws_default_route_table" "nrg_datalake_stage_default" {
  default_route_table_id = aws_vpc.nrg_datalake_stage.default_route_table_id

  tags = merge(local.common_tags, {
    Name            = "${local.common_name_prefix}-vpc-default-route-table"
    OWResourceName  = "${local.common_name_prefix}-vpc-default-route-table"
  })
}

####################
# Create Transit Gateway subnets
####################
resource "aws_subnet" "transit_gateway" {
  for_each = local.core_network_subnets.transit_gateway

  vpc_id            = aws_vpc.nrg_datalake_stage.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name            = "${local.common_name_prefix}-transit-gateway-${each.key}"
    OWResourceName  = "${local.common_name_prefix}-transit-gateway-${each.key}"
  })
}
