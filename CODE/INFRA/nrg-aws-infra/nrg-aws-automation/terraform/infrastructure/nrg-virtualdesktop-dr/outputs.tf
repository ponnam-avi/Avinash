####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in NEI Prod Account"
  value       = aws_vpc.nrg_virtualdesktop_dr_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.nrg_virtualdesktop_dr_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.nrg_virtualdesktop_dr_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.nrg_virtualdesktop_dr_vpc.cidr_block
}

####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output DR virtual desktop Project Subnets
####################
output "corp_subnet" {
  description = "Map of Project Corp subnet availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrg_virtualdesktop_dr_corp : subnet.availability_zone => subnet.id }
}

output "pci_subnet" {
  description = "Map of Project PCI subnet availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrg_virtualdesktop_dr_pci : subnet.availability_zone => subnet.id }
}

output "mgmt_subnet" {
  description = "Map of Project Mgmt subnet availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrg_virtualdesktop_dr_mgmt : subnet.availability_zone => subnet.id }
}

output "dmz_subnet" {
  description = "Map of Project DMZ subnet availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrg_virtualdesktop_dr_dmz : subnet.availability_zone => subnet.id }
}

output "nutanix_subnet" {
  description = "Map of Project Nutanix subnet availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrg_virtualdesktop_dr_nutanix : subnet.availability_zone => subnet.id }
}

output "citrixvad_subnet" {
  description = "Map of Project Citrix Vad subnet availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrg_virtualdesktop_dr_citrixvad : subnet.availability_zone => subnet.id }
}

output "firewall_subnet" {
  description = "Map of firewall subnet availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrg_virtualdesktop_dr_firewall : subnet.availability_zone => subnet.id }
}

output "vivint_subnet" {
  description = "Map of vivint subnet availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrg_virtualdesktop_dr_vivint : subnet.availability_zone => subnet.id }
}

output "mgmt2_subnet" {
  description = "Map of mgmt2 subnet availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrg_virtualdesktop_dr_mgmt2 : subnet.availability_zone => subnet.id }
}