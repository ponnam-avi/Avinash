/*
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

resource "aws_internet_gateway" "current_account_internet_gateway" {
  vpc_id = aws_vpc.current_account_vpc.id

  tags = {
    Name        = "${local.brand}-igw-${local.environment}"
    Environment = local.environment
  }
}
####################
# Set public route tables
####################
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.current_account_vpc.id
}

resource "aws_route" "public" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.current_account_internet_gateway.id
}

resource "aws_route_table_association" "public" {
  count          = length(local.project_subnets.public)
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

resource "aws_nat_gateway" "current_account_nat_gateway" {
  count         = length(local.project_subnets.private)
  allocation_id = element(aws_eip.nat.*.id, count.index)
  subnet_id     = element(aws_subnet.public.*.id, count.index)
  depends_on    = [aws_internet_gateway.current_account_internet_gateway]

  tags = {
    Name        = "${local.brand}-nat-${local.environment}-${format("%03d", count.index + 1)}"
    Environment = local.environment
  }
}

resource "aws_eip" "nat" {
  count = length(local.project_subnets.private)
  vpc   = true
}

####################
# Set private route tables
####################
resource "aws_route_table" "private" {
  count  = length(local.project_subnets.private)
  vpc_id = aws_vpc.current_account_vpc.id
}

resource "aws_route" "private" {
  count                  = length(local.project_subnets.private)
  route_table_id         = element(aws_route_table.private.*.id, count.index)
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = element(aws_nat_gateway.current_account_nat_gateway.*.id, count.index)
}

resource "aws_route_table_association" "private" {
  count          = length(local.project_subnets.private)
  subnet_id      = element(aws_subnet.private.*.id, count.index)
  route_table_id = element(aws_route_table.private.*.id, count.index)
}
*/