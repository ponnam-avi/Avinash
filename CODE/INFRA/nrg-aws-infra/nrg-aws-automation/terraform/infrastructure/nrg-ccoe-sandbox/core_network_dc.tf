####################
# Create VPC
####################
resource "aws_vpc" "current_account_vpc" {
  cidr_block           = local.vpc_options_dc.vpc_cidr_block
  instance_tenancy     = local.vpc_options_dc.instance_tenancy
  enable_dns_support   = local.vpc_options_dc.enable_dns_support
  enable_dns_hostnames = local.vpc_options_dc.enable_dns_hostnames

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
resource "aws_default_route_table" "nrg_cccoe_sandbox_default" {
  default_route_table_id = aws_vpc.current_account_vpc.default_route_table_id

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

resource "aws_route_table_association" "nrg_ccoe_sandbox_project_subnet_assoc" {
   for_each = aws_subnet.project_subnet

   subnet_id = each.value.id
   route_table_id = aws_default_route_table.nrg_cccoe_sandbox_default.id
}

####################
# Create Transit Gateway subnets
####################
resource "aws_subnet" "transit_gateway" {
  for_each = local.core_network_subnets_dc.transit_gateway_dc

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

 tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-transit-gateway-dc-${each.key}"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-transit-gateway-dc-${each.key}"
    }
  )
}