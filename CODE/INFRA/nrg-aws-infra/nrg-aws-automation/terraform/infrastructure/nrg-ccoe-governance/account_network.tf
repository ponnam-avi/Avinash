####################
# Create App subnets for NRG CCOE Governance project
####################
resource "aws_subnet" "app" {
  for_each = local.project_subnets.app

  vpc_id            = aws_vpc.nrg_ccoe_governance_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_ccoe_common_name_prefix}-app-subnet-${each.key}"
  })
}
