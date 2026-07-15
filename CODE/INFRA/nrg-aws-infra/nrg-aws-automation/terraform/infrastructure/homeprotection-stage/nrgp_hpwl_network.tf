####################
# Create Lambda subnets for NRG Protects HPWL project
####################
resource "aws_subnet" "nrgp_hpwl_lambda" {
  for_each = local.nrgp_hpwl_subnets.lambda

  vpc_id            = aws_vpc.homeprotection_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.homeprotection_stage_common_name_prefix}-nrgp-hpwl-lambda-subnet-${each.key}"
  })
}

####################
# Create ElastiCache subnets for NRG Protects HPWL project
####################
resource "aws_subnet" "nrgp_hpwl_cache" {
  for_each = local.nrgp_hpwl_subnets.cache

  vpc_id            = aws_vpc.homeprotection_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.homeprotection_stage_common_name_prefix}-nrgp-hpwl-cache-subnet-${each.key}"
  })
}

####################
# Create Elastic Container Service subnets for NRG Protects HPWL project
####################
resource "aws_subnet" "nrgp_hpwl_ecs" {
  for_each = local.nrgp_hpwl_subnets.ecs

  vpc_id            = aws_vpc.homeprotection_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.homeprotection_stage_common_name_prefix}-nrgp-hpwl-ecs-subnet-${each.key}"
  })
}
####################
# Create RDS subnets for NRG Protects HPWL project
####################
resource "aws_subnet" "nrgp_hpwl_rds" {
  for_each = local.nrgp_hpwl_subnets.rds

  vpc_id            = aws_vpc.homeprotection_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.homeprotection_stage_common_name_prefix}-nrgp-hpwl-rds-subnet-${each.key}"
  })
}
####################
# Create Private ALB subnets for NRG Protects HPWL project
####################
resource "aws_subnet" "nrgp_hpwl_privatealb" {
  for_each = local.nrgp_hpwl_subnets.privatealb

  vpc_id            = aws_vpc.homeprotection_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.homeprotection_stage_common_name_prefix}-nrgp-hpwl-privatealb-subnet-${each.key}"
  })
}
####################
# Create VPC Endpoints subnets for NRG Protects HPWL project
####################
resource "aws_subnet" "nrgp_hpwl_vpcendpoints" {
  for_each = local.nrgp_hpwl_subnets.vpcendpoints

  vpc_id            = aws_vpc.homeprotection_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.homeprotection_stage_common_name_prefix}-nrgp-hpwl-vpcendpoints-subnet-${each.key}"
  })
}

####################
# Create public subnets for NRG Protects HPWL project
# Used for Internet access, redundant NAT Gateways, and ALBs
####################
resource "aws_subnet" "nrgp_hpwl_public" {
  for_each = local.nrgp_hpwl_public_subnets

  vpc_id            = aws_vpc.homeprotection_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.homeprotection_stage_common_name_prefix}-nrgp-hpwl-public-subnet-${each.key}"
  })
}