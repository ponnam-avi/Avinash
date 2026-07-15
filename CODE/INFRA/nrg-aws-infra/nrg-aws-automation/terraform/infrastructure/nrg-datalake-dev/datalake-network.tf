

####################
#
# Settings for new VPC - Datalake team migrating to new VPC w/ larger CIDR 
#
####################

####################
# Create App subnets for new VPC
####################
resource "aws_subnet" "new_datalake" {
  for_each = local.datalake_subnets.app

  vpc_id            = aws_vpc.new_nrg_datalake_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.datalake_common_name_prefix}-new-datalake-subnet-${each.key}"
      OWResourceName = "${local.datalake_common_name_prefix}-new-datalake-subnet-${each.key}"
    }
  )
}
