####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in NRG BUSINESS OAM Dev Account"
  value       = aws_vpc.nrg_business_oam_dev_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.nrg_business_oam_dev_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.nrg_business_oam_dev_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.nrg_business_oam_dev_vpc.cidr_block
}


####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output nrg Business oam Project Subnets
####################
output "app_subnets" {
  description = "Map of Project App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.app : subnet.availability_zone => subnet.id }
}

output "alb_subnets" {
  description = "Map of Project App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.alb : subnet.availability_zone => subnet.id }
}

output "db_subnets" {
  description = "Map of Project App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.db : subnet.availability_zone => subnet.id }
}

output "lambda_subnets" {
  description = "Map of Project App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.lambda : subnet.availability_zone => subnet.id }
}

####################
# VPC Endpoints
####################
output "vpc_endpoint_ssm" {
  description = "Systems Manager endpoint"
  value       = aws_vpc_endpoint.nrg_dev_ssm
}

output "vpc_endpoint_api_gw" {
  description = "API Gateway endpoint"
  value       = aws_vpc_endpoint.nrg_dev_brokerapi_api_gw
}

output "vpc_endpoint_secrets_manager" {
  description = "Secrets Manager endpoint"
  value       = aws_vpc_endpoint.nrg_dev_secrets_mgr
}