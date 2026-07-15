####################
# Create App subnets for sap-finance project
####################
resource "aws_subnet" "sap_finance_app" {
  for_each = local.project_subnets.app

  vpc_id            = aws_vpc.nrg_sap_finance_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.sap_finance_common_name_prefix}-app-subnet-${each.key}"
  })
}


####################
# Create DB subnets for sap-finance project
####################
resource "aws_subnet" "sap_finance_db" {
  for_each = local.project_subnets.db

  vpc_id            = aws_vpc.nrg_sap_finance_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.sap_finance_common_name_prefix}-db-subnet-${each.key}"
  })
}
