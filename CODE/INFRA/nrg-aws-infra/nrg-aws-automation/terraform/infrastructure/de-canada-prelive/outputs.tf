####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in NRG homeprotection Prelive Account"
  value       = aws_vpc.de_canada_prelive_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.de_canada_prelive_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.de_canada_prelive_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.de_canada_prelive_vpc.cidr_block
}

output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = aws_s3_bucket.de_canada_sam_artifacts.id
}

####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output de canada prelive Project Subnets
####################
output "lambda_subnets" {
  description = "Map of Project App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.lambda : subnet.availability_zone => subnet.id }
}


####################
# Output de canada prelive ECS Subnets
####################
output "ecs_subnets" {
  description = "Map of ECS subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.ecs : subnet.availability_zone => subnet.id }
}
####################
# Output de canada prelive cache Subnets
####################
output "cache_subnets" {
  description = "Map of cache subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.cache : subnet.availability_zone => subnet.id }
}
####################
# Output de canada prelive spare Subnets
####################
output "spare_subnets" {
  description = "Map of spare subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.spare : subnet.availability_zone => subnet.id }
}
####################
# Output de canada prelive RDS Subnets
####################
output "rds_subnets" {
  description = "Map of RDS subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.rds : subnet.availability_zone => subnet.id }
}
####################
# Output de canada prelive VPC endpoints Subnets
####################
output "vpcendpoints_subnets" {
  description = "Map of VPC endpoints subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.vpcendpoints : subnet.availability_zone => subnet.id }
}
####################
# Output de canada prelive private ALB Subnets
####################
output "privatealb_subnets" {
  description = "Map of private ALB subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.privatealb : subnet.availability_zone => subnet.id }
}
