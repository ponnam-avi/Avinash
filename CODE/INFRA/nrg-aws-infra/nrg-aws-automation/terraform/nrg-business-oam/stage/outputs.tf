####################
# Project Name
####################
output "project_name" {
  description = "The name of the project, defined in locals"
  value       = local.project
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
  value       = module.business_oam_waf_stage.waf_acl_arn
}