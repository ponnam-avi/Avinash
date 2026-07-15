####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in NRG Datalake Sandbox Account"
  value       = aws_vpc.nrg_datalake_sandbox_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.nrg_datalake_sandbox_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.nrg_datalake_sandbox_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.nrg_datalake_sandbox_vpc.cidr_block
}

output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = aws_s3_bucket.sam_bucket.id
}

####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output Datalake App Subnets
####################
output "app_subnets" {
  description = "Map of App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.app : subnet.availability_zone => subnet.id }
}

####################
# Output NRG Data Marketplace POC Project Subnets
####################
output "data_marketplace_poc_app_subnets" {
  description = "Map of Data Marketplace POC App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.data_marketplace_poc_app : subnet.availability_zone => subnet.id }
}

output "data_marketplace_poc_search_subnets" {
  description = "Map of Search subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.data_marketplace_poc_search : subnet.availability_zone => subnet.id }
}
