####################
# Create VPC
####################
resource "aws_vpc" "current_account_vpc" {
  cidr_block           = local.vpc_options.vpc_cidr_block
  instance_tenancy     = local.vpc_options.instance_tenancy
  enable_dns_support   = local.vpc_options.enable_dns_support
  enable_dns_hostnames = local.vpc_options.enable_dns_hostnames

   tags = merge(
    local.common_tags,
    {
      Name = local.vpc_name
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc"
    },
    {
      flowlog = "all"
    }
  )
}

####################
# Get handle to VPC Main Route Table to set name tag
####################
resource "aws_default_route_table" "current_account_default" {
  default_route_table_id = aws_vpc.current_account_vpc.default_route_table_id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.default_rt_name}"
    },
    {
      OWResourceName = "${local.default_rt_name}"
    }
  )
}

####################
# Create Transit Gateway subnets
####################
#resource "aws_subnet" "transit_gateway" {
#  for_each = local.core_network_subnets.transit_gateway

#  vpc_id            = aws_vpc.current_account_vpc.id
#  cidr_block        = each.value.cidr
#  availability_zone = each.key

# tags = merge(
#    local.common_tags,
#    {
#      Name = "${local.subnet_base_name}-transit-gateway-${each.key}"
#    },
#    {
#      OWResourceName = "${local.subnet_base_name}-transit-gateway-${each.key}"
#    }
#  )
#}


#IGW/NGW/EIP createed as per John S request. Part of change CHG0055142 approved by security. 
####################
# Create Internet Gateway for Internet Access
####################
resource "aws_internet_gateway" "internet_gateway" {
  vpc_id = aws_vpc.current_account_vpc.id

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
  for_each = aws_subnet.public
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
  for_each      = aws_subnet.public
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

####################
# Create Public Route Table for Internet access
####################
resource "aws_route_table" "nrg_security_sandbox_public_route_table" {
  vpc_id = aws_vpc.current_account_vpc.id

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
resource "aws_route_table_association" "nrg_security_sandbox_public_subnet_associations" {
  for_each       = aws_subnet.public
  subnet_id      = each.value.id
  route_table_id = aws_route_table.nrg_security_sandbox_public_route_table.id
}

####################
# Create Route to Internet in Public Route Table
####################
resource "aws_route" "nrg_security_sandbox_internet_route" {
  route_table_id         = aws_route_table.nrg_security_sandbox_public_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.internet_gateway.id
}

