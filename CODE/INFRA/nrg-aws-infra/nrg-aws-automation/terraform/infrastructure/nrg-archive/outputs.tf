####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in NE Retail Dev Account"
  value       = aws_vpc.nrg_archive_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.nrg_archive_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.nrg_archive_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.nrg_archive_vpc.cidr_block
}

####################
# Output Public Route Table
####################
output "public_route_table_id" {
  description = "The ID of the public route table created for Internet access"
  value       = aws_route_table.nrg_archive_public_route_table
}

####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output Archive Project Subnets
####################

output "db_subnets" {
  description = "Map of Project DB subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.db : subnet.availability_zone => subnet.id }
}

####################
# Output Public Subnets
####################
output "public_subnets" {
  description = "Map of Public subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.public : subnet.availability_zone => subnet.id}
}