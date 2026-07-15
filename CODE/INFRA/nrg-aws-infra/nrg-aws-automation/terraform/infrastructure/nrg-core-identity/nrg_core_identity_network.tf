####################
# Create DC subnets for core-identity project
####################
resource "aws_subnet" "core_identity_dc" {
  for_each = local.project_subnets.dc

  vpc_id            = aws_vpc.nrg_core_identity_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.core_identity_common_name_prefix}-dc-subnet-${each.key}"
  })
}