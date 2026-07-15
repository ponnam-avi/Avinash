####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in NRG homeprotection Dev Account"
  value       = aws_vpc.current_account_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.current_account_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.current_account_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.current_account_vpc.cidr_block
}



output "public_subnets" {
  description = "Map of Project public subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.public : subnet.availability_zone => subnet.id }
}

output "private_subnets" {
  description = "Map of Project public subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.private : subnet.availability_zone => subnet.id }
}



