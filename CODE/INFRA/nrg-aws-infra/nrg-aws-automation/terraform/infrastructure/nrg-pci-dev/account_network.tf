####################
# Create App subnets for Current Account
# Define resources per subnet according to NRG namming convention 
# TODO: Create/Delete subnet sections by subnet names as per account requirements for example lambda, cache, db etc
####################
resource "aws_subnet" "app" {
  for_each = local.project_subnets.app

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-app-subnet-${each.key}"
  })
}

resource "aws_subnet" "vpcendpoints" {
  for_each = local.project_subnets.vpcendpoints

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-vpcendpoints-subnet-${each.key}"
  })
}

resource "aws_subnet" "db" {
  for_each = local.project_subnets.db

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-db-subnet-${each.key}"
  })
}

resource "aws_subnet" "ips" {
  for_each = local.project_subnets.ips

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-ips-subnet-${each.key}"
  })
}