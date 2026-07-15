####################
# Create App subnets for Online Enrollment project
####################
resource "aws_subnet" "app_network_app" {
  for_each = local.app_network_subnets.app

  vpc_id            = aws_vpc.reliant_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.app_network_common_name_prefix}-app-subnet-${each.key}"
  })
}


####################
# Create DB subnets for Online Account Management project
####################
resource "aws_subnet" "app_network_db" {
  for_each = local.app_network_subnets.db

  vpc_id            = aws_vpc.reliant_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.app_network_common_name_prefix}-db-subnet-${each.key}"
  })
}


####################
# Create Search subnets for Online Account Management project
####################
resource "aws_subnet" "app_network_cache" {
  for_each = local.app_network_subnets.cache

  vpc_id            = aws_vpc.reliant_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.app_network_common_name_prefix}-cache-subnet-${each.key}"
  })
}

####################
# Create Web subnets for Online Account Management project
####################
resource "aws_subnet" "app_network_vpc_endpoint" {
  for_each = local.app_network_subnets.vpc_endpoint

  vpc_id            = aws_vpc.reliant_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.app_network_common_name_prefix}-vpc-endpoint-subnet-${each.key}"
  })
}
