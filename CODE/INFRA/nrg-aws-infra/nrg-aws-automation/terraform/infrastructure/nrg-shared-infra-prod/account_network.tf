####################
# Create PrdStaticServer subnets for NRG shared-infra Prod project
####################
resource "aws_subnet" "PrdStaticServers1" {
  for_each = local.project_subnets.PrdStaticServers1

  vpc_id            = aws_vpc.nrg_shared_infra_prod_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_shared_infra_prod_common_name_prefix}-PrdStaticServers1-subnet-${each.key}"
  })
}

resource "aws_subnet" "PrdStaticServers2" {
  for_each = local.project_subnets.PrdStaticServers2

  vpc_id            = aws_vpc.nrg_shared_infra_prod_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_shared_infra_prod_common_name_prefix}-PrdStaticServers2-subnet-${each.key}"
  })
}
resource "aws_subnet" "PrdStaticServers3" {
  for_each = local.project_subnets.PrdStaticServers3

  vpc_id            = aws_vpc.nrg_shared_infra_prod_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_shared_infra_prod_common_name_prefix}-PrdStaticServers3-subnet-${each.key}"
  })
}
resource "aws_subnet" "PrdStaticServers4" {
  for_each = local.project_subnets.PrdStaticServers4

  vpc_id            = aws_vpc.nrg_shared_infra_prod_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_shared_infra_prod_common_name_prefix}-PrdStaticServers4-subnet-${each.key}"
  })
}
resource "aws_subnet" "StaticServers1" {
  for_each = local.project_subnets.StaticServers1

  vpc_id            = aws_vpc.nrg_shared_infra_prod_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_shared_infra_prod_common_name_prefix}-StaticServers1-subnet-${each.key}"
  })
}