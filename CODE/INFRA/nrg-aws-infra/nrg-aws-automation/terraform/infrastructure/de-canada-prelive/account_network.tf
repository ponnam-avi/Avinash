####################
# Create App subnets for NRG DEHQ project
####################
resource "aws_subnet" "lambda" {
  for_each = local.project_subnets.lambda

  vpc_id            = aws_vpc.de_canada_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.de_canada_prelive_common_name_prefix}-lambda-subnet-${each.key}"
  })
}


####################
# Create ECS subnets for NRG DE Canada project
####################
resource "aws_subnet" "ecs" {
  for_each          = local.project_subnets.ecs
  vpc_id            = aws_vpc.de_canada_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key
  tags = merge(local.common_tags, {
    Name = "${local.de_canada_prelive_common_name_prefix}-ecs-subnet-${each.key}"
  })
}
####################
# Create ElastiCache subnets for NRG DE Canada project
####################
resource "aws_subnet" "cache" {
  for_each          = local.project_subnets.cache
  vpc_id            = aws_vpc.de_canada_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key
  tags = merge(local.common_tags, {
    Name = "${local.de_canada_prelive_common_name_prefix}-cache-subnet-${each.key}"
  })
}
####################
# Create spare subnets for NRG DE Canada project
####################
resource "aws_subnet" "spare" {
  for_each          = local.project_subnets.spare
  vpc_id            = aws_vpc.de_canada_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key
  tags = merge(local.common_tags, {
    Name = "${local.de_canada_prelive_common_name_prefix}-spare-subnet-${each.key}"
  })
}
####################
# Create RDS subnets for NRG DE Canada project
####################
resource "aws_subnet" "rds" {
  for_each          = local.project_subnets.rds
  vpc_id            = aws_vpc.de_canada_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key
  tags = merge(local.common_tags, {
    Name = "${local.de_canada_prelive_common_name_prefix}-rds-subnet-${each.key}"
  })
}
####################
# Create VPC Endpoints subnets for NRG DE Canada project
####################
resource "aws_subnet" "vpcendpoints" {
  for_each          = local.project_subnets.vpcendpoints
  vpc_id            = aws_vpc.de_canada_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key
  tags = merge(local.common_tags, {
    Name = "${local.de_canada_prelive_common_name_prefix}-vpcendpoints-subnet-${each.key}"
  })
}
####################
# Create Private ALB subnets for NRG DE Canada project
####################
resource "aws_subnet" "privatealb" {
  for_each          = local.project_subnets.privatealb
  vpc_id            = aws_vpc.de_canada_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key
  tags = merge(local.common_tags, {
    Name = "${local.de_canada_prelive_common_name_prefix}-privatealb-subnet-${each.key}"
  })
}


