####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in Reliant Prelive Account"
  value       = aws_vpc.reliant_prelive_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.reliant_prelive_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.reliant_prelive_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.reliant_prelive_vpc.cidr_block
}

output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = aws_s3_bucket.reliant_sam_artifacts.id
}

####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output OE Project Subnets
####################
output "oe_app_subnets" {
  description = "Map of OE App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.oe_app : subnet.availability_zone => subnet.id }
}

output "oe_db_subnets" {
  description = "Map of OE DB subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.oe_db : subnet.availability_zone => subnet.id }
}

output "oe_search_subnets" {
  description = "Map of OE Search subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.oe_search : subnet.availability_zone => subnet.id }
}

output "oe_web_subnets" {
  description = "Map of OE Web subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.oe_web : subnet.availability_zone => subnet.id }
}

####################
# Output OAM Project Subnets
####################
output "app_network_app_subnets" {
  description = "Map of App Network App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.app_network_app : subnet.availability_zone => subnet.id }
}

output "app_network_db_subnets" {
  description = "Map of App Network DB subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.app_network_db : subnet.availability_zone => subnet.id }
}

output "app_network_cache_subnets" {
  description = "Map of App Network Search subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.app_network_cache : subnet.availability_zone => subnet.id }
}

output "app_network_vpc_endpoint_subnets" {
  description = "Map of App Network Web subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.app_network_vpc_endpoint : subnet.availability_zone => subnet.id }
}