####################
# Project Name
####################
output "project_name" {
  description = "The name of the project, defined in locals"
  value       = local.project
}

####################
# IAM Roles output
####################
output "ec2_iam_role" {
  description = "The arn of the Sitecore ec2 Instance role used by the application"
  value       = module.sitecore_ec2_iam_role_dev.role_arn
}

####################
# S3 outputs
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.s3_sam_bucket_id
}

####################
# VPC Security Group outputs
####################
output "dmz_security_group" {
  description = "The id of the DMZ security group"
  value       = aws_security_group.sitecore_dmz_sg.id
}

output "app_security_group" {
  description = "The id of the App security group"
  value       = aws_security_group.sitecore_app_sg.id
}

output "db_security_group" {
  description = "The id of the DB security group"
  value       = aws_security_group.sitecore_db_sg.id
}

####################
# VPC Subnet outputs
####################
output "sitecore_dmz_subnets" {
  description = "Map of Sitecore DMZ subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.sitecore_dmz_subnets
}

output "sitecore_app_subnets" {
  description = "Map of Sitecore App subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.sitecore_app_subnets
}

output "sitecore_solr_subnets" {
  description = "Map of Sitecore Solr subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.sitecore_solr_subnets
}

output "sitecore_db_subnets" {
  description = "Map of Sitecore DB subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.sitecore_db_subnets
}

####################
# RDS outputs
####################
output "rds_sitecord_db_endpoint" {
  description = "The endpoint that you can use to connect to the Sitecore RDS instance. "
  value       = aws_db_instance.sitecore_rds_instance.endpoint
}

output "rds_www_db_endpoint" {
  description = "The endpoint that you can use to connect to the WWW RDS instance. "
  value       = aws_db_instance.www_rds_instance.endpoint
}

####################
# ACM DNS Validation outputs
####################
output "acm_domain_validation_options_sitecore_default_www" {
  description = "DNS validation options for certificate registered in ACM for WWW"
  value       = aws_acm_certificate.nrg_sitecore_dev_cd_cert.domain_validation_options
}

output "acm_domain_validation_options_content_mgmt" {
  description = "DNS validation options for certificate registered in ACM for Content Mgmt"
  value       = aws_acm_certificate.nrg_sitecore_content_mgmt_dev_cert.domain_validation_options
}

output "acm_domain_validation_options_sitecore_public_sites" {
  description = "value"
  value       = [for domain in sort(local.sitecore_public_domains) : aws_acm_certificate.nrg_sitecore_dev_public_sites[domain].arn]
}

output "acm_domain_validation_options_sitecore_internal_sites" {
  description = "value"
  value       = [for domain in sort(local.sitecore_internal_domains) : aws_acm_certificate.nrg_sitecore_dev_internal_sites[domain].arn]
}

####################
# Output the Sitecore KMS Key used to share Sitecore AMIs with nrg-stage, and nrg-prod
#
# Note: Only needed in nrg-sitecore-dev project
#
####################
output "sitecore_kms_arn" {
  description = "The shared KMS key arn for the encrypting Sitecore shared AMIs"
  value       = aws_kms_key.nrg_dev_sitecore_kms_key.arn
}