





####################
#
# Settings for new VPC - Datalake team migrating to new VPC w/ larger CIDR 
#
####################

####################
# Create VPC
####################
resource "aws_vpc" "new_nrg_datalake_dev_vpc" {
  cidr_block           = local.new_vpc_options.vpc_cidr_block
  instance_tenancy     = local.new_vpc_options.instance_tenancy
  enable_dns_support   = local.new_vpc_options.enable_dns_support
  enable_dns_hostnames = local.new_vpc_options.enable_dns_hostnames

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc"
      OWResourceName = "${local.common_name_prefix}-vpc"
    }
  )
}

####################
# Create Transit Gateway subnets for new VPC
####################
resource "aws_subnet" "new_transit_gateway" {
  for_each = local.new_core_network_subnets.transit_gateway

  vpc_id            = aws_vpc.new_nrg_datalake_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-new-transit-gateway-${each.key}"
      OWResourceName = "${local.common_name_prefix}-new-transit-gateway-${each.key}"
    }
  )
}
