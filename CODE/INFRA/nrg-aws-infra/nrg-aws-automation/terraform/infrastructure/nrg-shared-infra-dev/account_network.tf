####################
# Create DevStaticServer subnets for NRG shared-infra Dev project
####################
resource "aws_subnet" "DevStaticServers1" {
  for_each = local.project_subnets.DevStaticServers1

  vpc_id            = aws_vpc.nrg_shared_infra_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_shared_infra_dev_common_name_prefix}-DevStaticServers1-subnet-${each.key}"
  })
}

resource "aws_subnet" "DevStaticServers2" {
  for_each = local.project_subnets.DevStaticServers2

  vpc_id            = aws_vpc.nrg_shared_infra_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_shared_infra_dev_common_name_prefix}-DevStaticServers2-subnet-${each.key}"
  })
}
resource "aws_subnet" "DevStaticServers3" {
  for_each = local.project_subnets.DevStaticServers3

  vpc_id            = aws_vpc.nrg_shared_infra_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_shared_infra_dev_common_name_prefix}-DevStaticServers3-subnet-${each.key}"
  })
}
resource "aws_subnet" "DevStaticServers4" {
  for_each = local.project_subnets.DevStaticServers4

  vpc_id            = aws_vpc.nrg_shared_infra_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_shared_infra_dev_common_name_prefix}-DevStaticServers4-subnet-${each.key}"
  })
}
resource "aws_subnet" "StaticServers1" {
  for_each = local.project_subnets.StaticServers1

  vpc_id            = aws_vpc.nrg_shared_infra_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_shared_infra_dev_common_name_prefix}-StaticServers1-subnet-${each.key}"
  })
}