####################
# Create App subnets for SimplySmart project
####################
resource "aws_subnet" "simplysmart_app" {
  for_each = local.project_subnets.ss_app

  vpc_id            = aws_vpc.nei_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.simplysmart_common_name_prefix}-app-subnet-${each.key}"
  })
}

####################
# Create DB subnets for SimplySmart project
####################
resource "aws_subnet" "simplysmart_db" {
  for_each = local.project_subnets.ss_db

  vpc_id            = aws_vpc.nei_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.simplysmart_common_name_prefix}-db-subnet-${each.key}"
  })
}
