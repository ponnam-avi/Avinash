####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in NRG Datalake Prod Account"
  value       = aws_vpc.nrg_datalake_prod.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.nrg_datalake_prod.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.nrg_datalake_prod.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.nrg_datalake_prod.cidr_block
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
# Output App Subnets
####################
output "datalake_subnets" {
  description = "Map of App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.datalake : subnet.availability_zone => subnet.id }
}

####################
# Output App Subnets
####################
output "databricks_subnets" {
  description = "Map of databricks subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.databricks : subnet.availability_zone => subnet.id }
}

####################
# Output NRG Data Marketplace Project Subnets
####################
output "data_marketplace_app_subnets" {
  description = "Map of Data Marketplace App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.data_marketplace_app : subnet.availability_zone => subnet.id }
}

output "data_marketplace_search_subnets" {
  description = "Map of Search subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.data_marketplace_search : subnet.availability_zone => subnet.id }
}

####################
# Output vpcendpoints Subnets
####################
output "vpcendpoints_subnets" {
  description = "Map of vpcendpoints subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.data_marketplace_prod_vpcendpoints : subnet.availability_zone => subnet.id }
}
