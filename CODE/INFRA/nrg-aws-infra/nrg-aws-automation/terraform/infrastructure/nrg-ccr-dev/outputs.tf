####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in NRG homeprotection Dev Account"
  value       = aws_vpc.ccr_dev_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.ccr_dev_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.ccr_dev_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.ccr_dev_vpc.cidr_block
}

output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = aws_s3_bucket.nrg_ccr_sam_artifacts.id
}

####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output Current Account Project Subnets
# Output = function name according to NRG naming standard
####################
output "lambda_subnets" {
  description = "Map of Project App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.lambda : subnet.availability_zone => subnet.id }
}

####################
# Output Current account Project Subnets
# Output = function name according to NRG naming standard
####################
output "spare1_subnets" {
  description = "Map of Project App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.spare1 : subnet.availability_zone => subnet.id }
}

####################
# Output Current account Project Subnets
# Output = function name according to NRG naming standard
####################
output "spare2_subnets" {
  description = "Map of Project App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.spare2 : subnet.availability_zone => subnet.id }
}

####################
# Output Current account Project Subnets
# Output = function name according to NRG naming standard
####################
output "vpcendpoints_subnets" {
  description = "Map of Project App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.vpcendpoints : subnet.availability_zone => subnet.id }
}