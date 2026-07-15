####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in NRG homeprotection stage Account"
  value       = aws_vpc.homeprotection_stage_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.homeprotection_stage_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.homeprotection_stage_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.homeprotection_stage_vpc.cidr_block
}

####################
# Output Private Route Table
####################
output "private_route_table_id" {
  description = "The IDs of the private route tables created for Internet access"
  value       = { for route_table in aws_route_table.homeprotection_stage_private_route_table : route_table.id => route_table.id }
}

####################
# Output Public Route Table
####################
output "public_route_table_id" {
  description = "The ID of the public route table created for Internet access"
  value       = aws_route_table.homeprotection_stage_public_route_table.id
}

####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output NRG Protects HPWL Project Subnets for Lambda
####################
output "nrgp_hpwl_lambda_subnets" {
  description = "Map of NRG Protects HPWL project Lambda subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrgp_hpwl_lambda : subnet.availability_zone => subnet.id }
}

####################
# Output NRG Protects HPWL Project Subnets for ElastiCache
####################
output "nrgp_hpwl_cache_subnets" {
  description = "Map of NRG Protects HPWL project ElastiCache subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrgp_hpwl_cache : subnet.availability_zone => subnet.id }
}

####################
# Output NRG Protects HPWL Project Subnets for Elastic Container Service
####################
output "nrgp_hpwl_ecs_subnets" {
  description = "Map of NRG Protects HPWL project ECS subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrgp_hpwl_ecs : subnet.availability_zone => subnet.id }
}
####################
# Output NRG Protects HPWL Project Subnets for RDS
####################
output "nrgp_hpwl_rds_subnets" {
  description = "Map of NRG Protects HPWL project RDS subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrgp_hpwl_rds : subnet.availability_zone => subnet.id }
}
####################
# Output NRG Protects HPWL Project Subnets for Private ALB
####################
output "nrgp_hpwl_privatealb_subnets" {
  description = "Map of NRG Protects HPWL project Private ALB subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrgp_hpwl_privatealb : subnet.availability_zone => subnet.id }
}
####################
# Output NRG Protects HPWL Project Subnets for VPC Endpoints
####################
output "nrgp_hpwl_vpcendpoints_subnets" {
  description = "Map of NRG Protects HPWL project VPC Endpoints subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrgp_hpwl_vpcendpoints : subnet.availability_zone => subnet.id }
}

####################
# Output NRG Protects HPWL Project Public Subnets
####################
output "nrgp_hpwl_public_subnets" {
  description = "Map of NRG Protects HPWL project Public subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.nrgp_hpwl_public : subnet.availability_zone => subnet.id }
}

####################
# Output homeprotection SAM artifacts bucket
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = aws_s3_bucket.sam_bucket.id
}
