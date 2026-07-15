####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in GMD Dev Account"
  value       = aws_vpc.nrg_pci_prod_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.nrg_pci_prod_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.nrg_pci_prod_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.nrg_pci_prod_vpc.cidr_block
}

output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = aws_s3_bucket.sam_artifacts.id
}

####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output Genesys Project Subnets
####################
output "genesys_app_subnets" {
  description = "Map of Genesys App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.genesys_app : subnet.availability_zone => subnet.id }
}

####################
# Output PCI Project app Subnets
####################
output "pci_app_subnets" {
  description = "Map of pci App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.pci_app : subnet.availability_zone => subnet.id }
}

####################
# Output PCI Project vpcendpoint Subnets
####################
output "pci_vpcendpoint_subnets" {
  description = "Map of pci vpcendpoint subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.pci_vpcendpoint : subnet.availability_zone => subnet.id }
}

####################
# Output PCI Project db Subnets
####################
output "pci_db_subnets" {
  description = "Map of pci db subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.pci_db: subnet.availability_zone => subnet.id }
}
