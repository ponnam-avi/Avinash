####################
# Output VPC Info
####################


output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = aws_s3_bucket.sam_bucket.id
}

####################
#
# Settings for new VPC - Datalake team migrating to new VPC w/ larger CIDR 
#
####################

####################
# Output VPC Info for new VPC
####################
output "new_vpc_id" {
  description = "The ID of the VPC created for the VPC in NRG Datalake Dev Account"
  value       = aws_vpc.new_nrg_datalake_dev_vpc.id
}

output "new_vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.new_nrg_datalake_dev_vpc.default_route_table_id
}

output "new_vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.new_nrg_datalake_dev_vpc.default_security_group_id
}

output "new_vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.new_nrg_datalake_dev_vpc.cidr_block
}

####################
# Output Core Transit Gateway Subnets for new VPC
####################
output "new_transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.new_transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output App Subnets for new VPC
####################
output "new_datalake_subnets" {
  description = "Map of App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.new_datalake : subnet.availability_zone => subnet.id }
}

####################
# Output NRG Data Marketplace Dev Project Subnets
####################
output "data_marketplace_dev_app_subnets" {
  description = "Map of Data Marketplace DEV App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.data_marketplace_dev_app : subnet.availability_zone => subnet.id }
}

output "data_marketplace_dev_search_subnets" {
  description = "Map of Search subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.data_marketplace_dev_search : subnet.availability_zone => subnet.id }
}
