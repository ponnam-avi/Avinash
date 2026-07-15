####################
# Create App subnets for Current Account
# Define resources per subnet according to NRG namming convention 
# TODO: Create/Delete subnet sections by subnet names as per account requirements for example lambda, cache, db etc
####################
resource "aws_subnet" "spare2" {
  for_each = local.project_subnets.spare2

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-spare2-subnet-${each.key}"
  })
}

resource "aws_subnet" "spare1" {
  for_each = local.project_subnets.spare1

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-spare1-subnet-${each.key}"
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

resource "aws_subnet" "app" {
  for_each = local.project_subnets.app

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-app-subnet-${each.key}"
  })
}

resource "aws_subnet" "cache" {
  for_each = local.project_subnets.cache

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-cache-subnet-${each.key}"
  })
}

resource "aws_subnet" "vpc_endpoint" {
  for_each = local.project_subnets.vpc_endpoint

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-vpc_endpoint-subnet-${each.key}"
  })
}

resource "aws_subnet" "unassigned" {
  for_each = local.project_subnets.unassigned

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-unassigned-subnet-${each.key}"
  })
}

