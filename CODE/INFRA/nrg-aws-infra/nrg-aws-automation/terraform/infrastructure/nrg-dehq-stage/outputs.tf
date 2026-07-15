####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in NRG DEHQ stage Account"
  value       = aws_vpc.nrg_dehq_stage_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.nrg_dehq_stage_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.nrg_dehq_stage_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.nrg_dehq_stage_vpc.cidr_block
}


####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output NE Retail Project Subnets
####################
output "lambda_subnets" {
  description = "Map of Project App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.lambda : subnet.availability_zone => subnet.id }
}
