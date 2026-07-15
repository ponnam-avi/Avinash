####################
# Create App subnets for NE Retail project
####################
resource "aws_subnet" "public_app" {
  for_each = local.project_subnets.public_app

  vpc_id            = aws_vpc.ne_retail_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.ne_retail_common_name_prefix}-public-app-subnet-${each.key}"
  })
}

resource "aws_subnet" "private_app" {
  for_each = local.project_subnets.private_app

  vpc_id            = aws_vpc.ne_retail_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.ne_retail_common_name_prefix}-private-app-subnet-${each.key}"
  })
}


####################
# Create DB subnets for NE Retail project
####################
resource "aws_subnet" "private_db" {
  for_each = local.project_subnets.private_db

  vpc_id            = aws_vpc.ne_retail_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.ne_retail_common_name_prefix}-private-db-subnet-${each.key}"
  })
}
