####################
# Create DB subnets for NRG Archive project
####################
resource "aws_subnet" "db" {
  for_each = local.project_subnets.db

  vpc_id            = aws_vpc.nrg_archive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_archive_common_name_prefix}-db-subnet-${each.key}"
  })
}

####################
# Create public subnets for NRG Archive project Internet access
####################
resource "aws_subnet" "public" {
  for_each = local.public_subnets

  vpc_id            = aws_vpc.nrg_archive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_archive_common_name_prefix}-public-subnet-${each.key}"
  })
}
