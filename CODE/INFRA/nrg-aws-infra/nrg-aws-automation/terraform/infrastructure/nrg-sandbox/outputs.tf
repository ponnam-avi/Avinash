####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in GMD Dev Account"
  value       = aws_vpc.nrg_dev_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.nrg_dev_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.nrg_dev_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.nrg_dev_vpc.cidr_block
}

output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = aws_s3_bucket.sam_artifacts.id
}

output "igw" {
  description = "The ID of the Internet Gateway"
  value       = aws_internet_gateway.nrg_sandbox_igw.id
}

####################
# VPC Endpoint outputs
####################
output "s3_vpc_endpoint" {
  description = "S3 VPC Endpoint"
  value       = aws_vpc_endpoint.nrg_sandbox_s3.id
}

####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output aem app Project Subnets
####################
output "aem_app_subnets" {
  description = "Map of aem App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.aem_app : subnet.availability_zone => subnet.id }
}

####################
# Output aem dmz Subnets
####################
output "aem_dmz_subnets" {
  description = "Map of aem dmz subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.aem_dmz : subnet.availability_zone => subnet.id }
}

####################
# Output aem mb app Project Subnets
####################
output "aem_mb_app_subnets" {
  description = "Map of aem mb App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.aem_mb_app : subnet.availability_zone => subnet.id }
}

####################
# Output aem mb dmz Subnets
####################
output "aem_mb_dmz_subnets" {
  description = "Map of aem mb dmz subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.aem_mb_dmz : subnet.availability_zone => subnet.id }
}
