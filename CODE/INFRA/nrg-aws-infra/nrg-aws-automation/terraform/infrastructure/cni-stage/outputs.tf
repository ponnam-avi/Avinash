####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in CNI Stage Account"
  value       = aws_vpc.cni_stage_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.cni_stage_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.cni_stage_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.cni_stage_vpc.cidr_block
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
# Output CNI Project Subnets
####################
output "businessapi_app_subnets" {
  description = "Map of Retail Choice App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.businessapi_app : subnet.availability_zone => subnet.id }
}

####################
# Output CNI Project Subnets
####################
output "businessapi_app2_subnets" {
  description = "Map of Retail Choice App2 subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.businessapi_app2 : subnet.availability_zone => subnet.id }
}
