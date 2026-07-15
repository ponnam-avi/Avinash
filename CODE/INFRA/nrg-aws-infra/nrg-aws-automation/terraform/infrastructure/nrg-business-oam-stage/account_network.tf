#######################################################
# Create App subnets for NRG BUSINESS OAM-stage project
#######################################################
#resource "aws_subnet" "app" {
#  for_each = local.project_subnets.app

#  vpc_id            = aws_vpc.nrg_business_oam_stage_vpc.id
#  cidr_block        = each.value.cidr
#  availability_zone = each.key

#  tags = merge(local.common_tags, {
#    Name = "${local.nrg_business_oam_common_name_prefix}-app-subnet-${each.key}"
#  })
#}

