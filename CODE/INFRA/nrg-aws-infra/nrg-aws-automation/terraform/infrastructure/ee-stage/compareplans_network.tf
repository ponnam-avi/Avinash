####################
# Create App subnets for Compareplans project
####################
resource "aws_subnet" "compareplans_app" {
  for_each = local.compareplans_project_subnets.app

  vpc_id            = aws_vpc.ee_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.compareplans_common_name_prefix}-app-subnet-${each.key}"
  })
}

