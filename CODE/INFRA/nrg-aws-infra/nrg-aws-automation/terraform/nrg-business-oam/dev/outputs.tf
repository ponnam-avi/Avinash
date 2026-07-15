####################
# Project Name
####################
output "project_name" {
  description = "The name of the project, defined in locals"
  value       = local.project
}

####################
# VPC Subnet outputs
# 
# Note: from infrastructure workspace: infrastructure-nrg-prelive
####################
output "app_subnets" {
  description = "Map of OE App subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.nrg_business_infrastructure_workspace.outputs.lambda_subnets
}

####################
# S3 SAM Output
####################
output "sam_bucket" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = aws_s3_bucket.sam_bucket.id
}

####################
# WAF ACL output
####################
output "waf_acl_arn_api_gw" {
  description = "The ARN of the WAF WebACL"
  value       = module.business_oam_waf_dev.waf_acl_arn
}