####################
# Create App subnets for NRG WSE - Weekly Summary Email project
####################
resource "aws_subnet" "wse_app" {
  for_each = local.wse_subnets.app

  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.wse_common_name_prefix}-app-subnet-${each.key}"
      OWResourceName = "${local.wse_common_name_prefix}-app-subnet-${each.key}"
    }
  )
}

