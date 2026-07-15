####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in NRG homeprotection Prod Account"
  value       = aws_vpc.nrg_shared_infra_prod_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.nrg_shared_infra_prod_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.nrg_shared_infra_prod_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.nrg_shared_infra_prod_vpc.cidr_block
}


####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output nrg-shared-infra-prod Project Subnets
####################
output "PrdStaticServers1_subnets" {
  description = "Map of Project PrdStaticServers1 subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.PrdStaticServers1 : subnet.availability_zone => subnet.id }
}

####################
# Output nrg-shared-infra-prod Project Subnets
####################
output "PrdStaticServers2_subnets" {
  description = "Map of Project PrdStaticServers2 subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.PrdStaticServers2 : subnet.availability_zone => subnet.id }
}
####################
# Output nrg-shared-infra-prod Project Subnets
####################
output "PrdStaticServers3_subnets" {
  description = "Map of Project PrdStaticServers3 subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.PrdStaticServers3 : subnet.availability_zone => subnet.id }
}
####################
# Output nrg-shared-infra-prod Project Subnets
####################
output "PrdStaticServers4_subnets" {
  description = "Map of Project PrdStaticServers4 subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.PrdStaticServers4 : subnet.availability_zone => subnet.id }
}
####################
# Output nrg-shared-infra-prod Project Subnets
####################
output "StaticServers1_subnets" {
  description = "Map of Project StaticServers1 subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.StaticServers1 : subnet.availability_zone => subnet.id }
}
