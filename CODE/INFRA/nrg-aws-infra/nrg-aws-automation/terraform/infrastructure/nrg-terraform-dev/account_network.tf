####################
# Create App subnets for Current Account
# Define resources per subnet according to NRG namming convention 
# TODO: Create/Delete subnet sections by subnet names as per account requirements for example lambda, cache, db etc
####################
resource "aws_subnet" "lambda" {
  for_each = local.project_subnets.lambda

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-lambda-subnet-${each.key}"
  })
}

resource "aws_subnet" "cache" {
  for_each = local.project_subnets.cache

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-cache-subnet-${each.key}"
  })
}

resource "aws_subnet" "db" {
  for_each = local.project_subnets.db

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-db-subnet-${each.key}"
  })
}