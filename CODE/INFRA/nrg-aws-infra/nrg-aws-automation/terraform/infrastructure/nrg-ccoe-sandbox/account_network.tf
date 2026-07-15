/*
####################
# Create App subnets for Current Account
# Define resources per subnet according to NRG namming convention 
# TODO: Create/Delete subnet sections by subnet names as per account requirements for example lambda, cache, db etc
####################
resource "aws_subnet" "public" {
  for_each = local.project_subnets.public

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  map_public_ip_on_launch = true

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-public-subnet-${each.key}"
  })
}

resource "aws_subnet" "private" {
  for_each = local.project_subnets.private

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-private-subnet-${each.key}"
  })
}
*/