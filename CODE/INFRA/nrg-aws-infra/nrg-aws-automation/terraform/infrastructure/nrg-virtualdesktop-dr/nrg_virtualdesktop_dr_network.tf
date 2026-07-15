####################
# Create Corp subnet for nrg_virtualdesktop_dr project
####################
resource "aws_subnet" "nrg_virtualdesktop_dr_corp" {
  for_each = local.project_subnets.corp

  vpc_id            = aws_vpc.nrg_virtualdesktop_dr_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_virtualdesktop_dr_common_name_prefix}-corp-subnet-${each.key}"
  })
}

####################
# Create PCI subnet for virtual desktop dr project
####################
resource "aws_subnet" "nrg_virtualdesktop_dr_pci" {
  for_each = local.project_subnets.pci

  vpc_id            = aws_vpc.nrg_virtualdesktop_dr_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_virtualdesktop_dr_common_name_prefix}-pci-subnet-${each.key}"
  })
}

####################
# Create Mgmt subnet for virtual desktop dr project
####################
resource "aws_subnet" "nrg_virtualdesktop_dr_mgmt" {
  for_each = local.project_subnets.mgmt

  vpc_id            = aws_vpc.nrg_virtualdesktop_dr_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_virtualdesktop_dr_common_name_prefix}-mgmt-subnet-${each.key}"
  })
}

####################
# Create DMZ subnet for virtual desktop dr project
####################
resource "aws_subnet" "nrg_virtualdesktop_dr_dmz" {
  for_each = local.project_subnets.dmz

  vpc_id            = aws_vpc.nrg_virtualdesktop_dr_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_virtualdesktop_dr_common_name_prefix}-dmz-subnet-${each.key}"
  })
}

####################
# Create Nutanix subnet for virtual desktop dr project
####################
resource "aws_subnet" "nrg_virtualdesktop_dr_nutanix" {
  for_each = local.project_subnets.nutanix

  vpc_id            = aws_vpc.nrg_virtualdesktop_dr_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_virtualdesktop_dr_common_name_prefix}-nutanix-subnet-${each.key}"
  })
}

####################
# Create Citrix Vad subnet for virtual desktop dr project
####################
resource "aws_subnet" "nrg_virtualdesktop_dr_citrixvad" {
  for_each = local.project_subnets.citrixvad

  vpc_id            = aws_vpc.nrg_virtualdesktop_dr_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_virtualdesktop_dr_common_name_prefix}-citrixvad-subnet-${each.key}"
  })
}

####################
# Create Firewall subnet for virtual desktop dr project
####################
resource "aws_subnet" "nrg_virtualdesktop_dr_firewall" {
  for_each = local.project_subnets.firewall

  vpc_id            = aws_vpc.nrg_virtualdesktop_dr_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_virtualdesktop_dr_common_name_prefix}-firewall-subnet-${each.key}"
  })
}

####################
# Create vivint subnet for virtual desktop dr project
####################
resource "aws_subnet" "nrg_virtualdesktop_dr_vivint" {
  for_each = local.project_subnets.vivint

  vpc_id            = aws_vpc.nrg_virtualdesktop_dr_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_virtualdesktop_dr_common_name_prefix}-vivint-subnet-${each.key}"
  })
}

####################
# Create Mgmt2 subnet for virtual desktop dr project
####################
resource "aws_subnet" "nrg_virtualdesktop_dr_mgmt2" {
  for_each = local.project_subnets.mgmt2

  vpc_id            = aws_vpc.nrg_virtualdesktop_dr_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_virtualdesktop_dr_common_name_prefix}-mgmt2-subnet-${each.key}"
  })
}