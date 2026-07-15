####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in NRG homeprotection Dev Account"
  value       = aws_vpc.cloudops_testing_spoke_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.cloudops_testing_spoke_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.cloudops_testing_spoke_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.cloudops_testing_spoke_vpc.cidr_block
}


####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output Current account Project Test instance DNS entry
####################
# output "DNS" {
#   value = aws_instance.test_webserver.public_dns
# }

####################
# Output Current Account Project Subnets
# Output = function name according to NRG naming standard
# TODO: foreach group of services needed per az create a subnet sectipon below and name them accordingly.
# TODO: examples lambda, cache etc. 
####################
output "az1a_subnets" {
  description = "Map of Project App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.az1a : subnet.availability_zone => subnet.id }
}

####################
# Output Current account Project Subnets
# Output = function name according to NRG naming standard
####################
output "az1b_subnets" {
  description = "Map of Project App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.az1b : subnet.availability_zone => subnet.id }
}

