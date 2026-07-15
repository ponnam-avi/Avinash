####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in NRG homeprotection prelive Account"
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


####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output Current Account Project Subnets
# Output = function name according to NRG naming standard
# TODO: foreach group of services needed per az create a subnet sectipon below and name them accordingly.
# TODO: examples lambda, cache etc. 
####################
output "spare3_subnets" {
  description = "Map of Project spare3 subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.spare3 : subnet.availability_zone => subnet.id }
}

output "spare1_subnets" {
  description = "Map of Project spare1 subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.spare1 : subnet.availability_zone => subnet.id }
}

output "app_subnets" {
  description = "Map of Project App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.app : subnet.availability_zone => subnet.id }
}

output "spare2_subnets" {
  description = "Map of Project spare2 subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.spare2 : subnet.availability_zone => subnet.id }
}

output "db_subnets" {
  description = "Map of Project db subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.db : subnet.availability_zone => subnet.id }
}

output "alb_subnets" {
  description = "Map of Project alb subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.alb : subnet.availability_zone => subnet.id }
}

output "cache_subnets" {
  description = "Map of Project cache subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.cache : subnet.availability_zone => subnet.id }
}

output "vpcendpoint_subnets" {
  description = "Map of Project vpcendpoints subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.vpcendpoint : subnet.availability_zone => subnet.id }
}