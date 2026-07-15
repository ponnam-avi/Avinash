####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the VPC in GMD Dev Account"
  value       = aws_vpc.nrg_stage_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.nrg_stage_vpc.default_route_table_id
}

output "vpc_default_security_group_id" {
  description = "The ID of the security group created by default on VPC creation"
  value       = aws_vpc.nrg_stage_vpc.default_security_group_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.nrg_stage_vpc.cidr_block
}

output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = aws_s3_bucket.nrg_sam_artifacts.id
}

output "igw" {
  description = "The ID of the Internet Gateway"
  value       = aws_internet_gateway.nrg_stage_igw.id
}

####################
# VPC Endpoint outputs
####################
output "s3_vpc_endpoint" {
  description = "S3 VPC Endpoint"
  value       = aws_vpc_endpoint.nrg_stage_s3.id
}

####################
# Output Core Transit Gateway Subnets
####################
output "transit_gateway_subnets" {
  description = "Map of Transit Gateway subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.transit_gateway : subnet.availability_zone => subnet.id }
}

####################
# Output NRG Weekkly Summary Email Project Subnets
####################
output "wse_app_subnets" {
  description = "Map of Weekly Summary Email App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.wse_app : subnet.availability_zone => subnet.id }
}

####################
# Output NRG Dev Sitecore Project Subnets
####################
output "sitecore_dmz_subnets" {
  description = "Map of Sitecore DMZ subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.sitecore_dmz : subnet.availability_zone => subnet.id }
}

output "sitecore_app_subnets" {
  description = "Map of Sitecore App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.sitecore_app : subnet.availability_zone => subnet.id }
}

output "sitecore_solr_subnets" {
  description = "Map of Sitecore Solr subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.sitecore_solr : subnet.availability_zone => subnet.id }
}

output "sitecore_db_subnets" {
  description = "Map of Sitecore DB subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.sitecore_db : subnet.availability_zone => subnet.id }
}

####################
# Output NRG Stage AEM Project Subnets
####################
output "aem_dmz_subnets" {
  description = "Map of AEM DMZ subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.aem_dmz : subnet.availability_zone => subnet.id }
}

output "aem_app_subnets" {
  description = "Map of AEM App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.aem_app : subnet.availability_zone => subnet.id }
}

output "aem_spare1_subnets" {
  description = "Map of AEM spare subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.aem_spare1 : subnet.availability_zone => subnet.id }
}

output "aem_spare2_subnets" {
  description = "Map of AEM spare subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.aem_spare2 : subnet.availability_zone => subnet.id }
}

####################
# Output NRG Stage AEM MB Project Subnets
####################
output "aem_mb_dmz_subnets" {
  description = "Map of AEM MB DMZ subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.aem_mb_dmz : subnet.availability_zone => subnet.id }
}

output "aem_mb_app_subnets" {
  description = "Map of AEM MB App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.aem_mb_app : subnet.availability_zone => subnet.id }
}

output "aem_mb_spare_subnets" {
  description = "Map of AEM MB spare subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.aem_mb_spare : subnet.availability_zone => subnet.id }
}

####################
# Output NRG Dev API Project Subnets
####################

output "api_spare_subnets" {
  description = "Map of api spare subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.api_spare : subnet.availability_zone => subnet.id }
}

output "api_app_subnets" {
  description = "Map of api app subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.api_app : subnet.availability_zone => subnet.id }
}

output "api_db_subnets" {
  description = "Map of api db subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.api_db : subnet.availability_zone => subnet.id }
}

output "api_cache_subnets" {
  description = "Map of api cache subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.api_cache : subnet.availability_zone => subnet.id }
}

output "api_lb_subnets" {
  description = "Map of api lb subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.api_lb : subnet.availability_zone => subnet.id }
}

output "api_vpc_interface_subnets" {
  description = "Map of api vpc interface subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.api_vpc_interface : subnet.availability_zone => subnet.id }
}
