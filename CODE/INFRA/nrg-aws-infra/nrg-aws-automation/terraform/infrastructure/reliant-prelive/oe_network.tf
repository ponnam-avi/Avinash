####################
# Create Web subnets for Online Enrollment project
####################
resource "aws_subnet" "oe_web" {
  for_each = local.oe_subnets.web

  vpc_id            = aws_vpc.reliant_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.oe_common_name_prefix}-web-subnet-${each.key}"
  })
}

####################
# Create App subnets for Online Enrollment project
####################
resource "aws_subnet" "oe_app" {
  for_each = local.oe_subnets.app

  vpc_id            = aws_vpc.reliant_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.oe_common_name_prefix}-app-subnet-${each.key}"
  })
}

####################
# Create DB subnets for Online Enrollment project
####################
resource "aws_subnet" "oe_db" {
  for_each = local.oe_subnets.db

  vpc_id            = aws_vpc.reliant_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.oe_common_name_prefix}-db-subnet-${each.key}"
  })
}

####################
# Create Search subnets for Online Enrollment project
####################
resource "aws_subnet" "oe_search" {
  for_each = local.oe_subnets.search

  vpc_id            = aws_vpc.reliant_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.oe_common_name_prefix}-search-subnet-${each.key}"
  })
}
