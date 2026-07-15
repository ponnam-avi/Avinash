#######################################################
# Create App subnets for NRG BUSINESS OAM-DEV project
#######################################################
resource "aws_subnet" "app" {
  for_each = local.project_subnets.app

  vpc_id            = aws_vpc.nrg_business_oam_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_business_oam_common_name_prefix}-app-subnet-${each.key}"
  })
}

resource "aws_subnet" "alb" {
  for_each = local.project_subnets.alb

  vpc_id            = aws_vpc.nrg_business_oam_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_business_oam_common_name_prefix}-alb-subnet-${each.key}"
  })
}

resource "aws_subnet" "db" {
  for_each = local.project_subnets.db

  vpc_id            = aws_vpc.nrg_business_oam_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_business_oam_common_name_prefix}-db-subnet-${each.key}"
  })
}

resource "aws_subnet" "lambda" {
  for_each = local.project_subnets.lambda

  vpc_id            = aws_vpc.nrg_business_oam_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_business_oam_common_name_prefix}-lambda-subnet-${each.key}"
  })
}