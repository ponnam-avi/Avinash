####################
# Create DMZ subnets for NRG AEM MB project
####################
resource "aws_subnet" "aem_mb_dmz" {
  for_each = local.aem_mb_subnets.dmz

  vpc_id            = aws_vpc.nrg_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.aem_common_name_prefix}-mb-dmz-subnet-${each.key}"
  })
}

####################
# Create App subnets for NRG AEM project
####################
resource "aws_subnet" "aem_mb_app" {
  for_each = local.aem_mb_subnets.app

  vpc_id            = aws_vpc.nrg_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.aem_common_name_prefix}-mb-app-subnet-${each.key}"
  })
}

####################
# Create Spare subnets for NRG AEM MB project
####################
resource "aws_subnet" "aem_mb_spare" {
  for_each = local.aem_mb_subnets.spare

  vpc_id            = aws_vpc.nrg_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.aem_common_name_prefix}-mb-spare-subnet-${each.key}"
  })
}
