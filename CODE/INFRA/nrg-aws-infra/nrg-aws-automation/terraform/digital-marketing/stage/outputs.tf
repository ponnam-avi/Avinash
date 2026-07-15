####################
# Project Name
####################
output "project_name" {
  description = "The name of the project, defined in locals"
  value       = local.project
}

##############################
# S3 Ops Assets Bucket
##############################
output "s3_digital_ops_assets_bucket_id" {
  description = "S3 bucket for all marketing/wheelock ops config"
  value       = module.digital_ops_assets_s3.bucket_id
}

output "ops_assets_bucket_arn" {
  description = "ARN of the ops assets bucket"
  value       = module.digital_ops_assets_s3.arn
}

##############################
# S3 Logs Bucket
##############################
output "s3_logs_bucket_id" {
  description = "S3 bucket for CloudFront access logs"
  value       = module.digital_logs_s3.bucket_id
}

output "s3_logs_bucket_arn" {
  description = "ARN of the CloudFront logs bucket"
  value       = module.digital_logs_s3.arn
}

##############################
# Sam Artifacts Bucket
##############################
output "sam_artifacts_s3_bucket_id" {
  description = "The id of the s3 bucket to store serverless artifacts for the AWS account"
  value       = module.sam_artifacts_s3.bucket_id
}

output "sam_artifacts_s3_arn" {
  description = "The ARN of the s3 bucket to store serverless artifacts for the AWS account"
  value       = module.sam_artifacts_s3.arn
}

output "sam_artifacts_wheelock_folder_path" {
  description = "The path of wheelock folder in SAM Artifacts bucket"
  value       = local.sam_bucket_wheelock_folder_path 
}

output "sam_artifacts_marketing_microsites_folder_path" {
  description = "The path of Marketing microsites folder in SAM Artifacts bucket"
  value       = local.sam_bucket_marketing_microsites_folder_path 
}

##############################
# Static Assets Bucket outputs
##############################
output "digital_marketing_static_assets_s3_bucket_id" {
  description = "The id of the s3 bucket digital marketing appliction assets"
  value       = module.digital_marketing_static_assets_s3.bucket_id
}

output "digital_marketing_static_assets_s3_arn" {
  description = "The ARN of the s3 bucket digital marketing appliction assets"
  value       = module.digital_marketing_static_assets_s3.arn
}

output "wheelock_static_assets_folder_path" {
  description = "The path of wheelock folder digital marketing s3 bucket"
  value       = local.Wheelock_static_assets_s3_folder_path
}

output "marketing_microsites_static_assets_folder_path" {
  description = "The name of Marketing microsites digital marketing s3 bucket"
  value       = local.marketing_microsites_static_assets_s3_folder_path 
}


####################
# WAF ACL Outputs
####################
output "digital_cloudfront_wafv2_acl_arn" {
  value = module.digital_cloudfront_wafv2_acl.waf_acl_arn
  description = "Web ACL ARN for Digital CloudFronts"
}
 
output "digital_regional_wafv2_acl_arn" {
  value = module.digital_regional_wafv2_acl.waf_acl_arn
  description = "Web ACL ARN for Digital Regional resources"
}

####################
# ECS Cluster Outputs
####################
output "digital_marketing_ecs_cluster_arn" {
  value = aws_ecs_cluster.digital_marketing_svc_ecs_cluster.id
}


####################
# ALB Outputs
####################
output "digital_marketing_alb_arn" {
  description = "The ARN of the  Application Load Balancer"
  value       = aws_lb.digital_marketing_alb.arn
}

output "digital_marketing_alb_dns_name" {
  description = "The DNS name of the  Application Load Balancer"
  value       = aws_lb.digital_marketing_alb.dns_name
}

####################
# Target Group Outputs
####################
output "digital_marketing_target_group_arns" {
  description = "The map of target group ARNs, keyed by each alias"
  value = {
    for key, tg in aws_lb_target_group.digital_marketing_tg :
    key => tg.arn
  }
}

####################
# Listener Outputs
####################
output "digital_marketing_http_listener_arn" {
  description = "The ARN of the HTTP listener on the  ALB"
  value       = aws_lb_listener.digital_marketing_http_listener.arn
}

output "digital_marketing_https_listener_arn" {
  description = "The ARN of the HTTPS listener on the  ALB"
  value       = aws_lb_listener.digital_marketing_https_listener.arn
}


output "digital_marketing_listener_rule_arns" {
  description = "The map of listener rule ARNs for each host-header condition"
  value = {
    for host, rule in aws_lb_listener_rule.forward_to_respective_tg :
    host => rule.arn
  }
}

####################
# CloudFront Outputs
####################
output "marketing_microsites_cloudfront_distribution_id" {
  description = "The ID of the Marketing Microsites CloudFront distribution"
  value       = module.marketing_microsites_cloudfront.cloudfront_distribution_id
}

output "marketing_microsites_cloudfront_distribution_arn" {
  description = "The ARN of the Marketing Microsites CloudFront distribution"
  value       = module.marketing_microsites_cloudfront.cloudfront_distribution_arn
}

output "marketing_microsites_cloudfront_domain_name" {
  description = "The domain name of the Marketing Microsites CloudFront distribution"
  value       = module.marketing_microsites_cloudfront.cloudfront_distribution_domain_name
}

output "marketing_microsites_cloudfront_hosted_zone_id" {
  description = "The hosted zone ID for the Marketing Microsites CloudFront distribution"
  value       = module.marketing_microsites_cloudfront.cloudfront_distribution_hosted_zone_id
}

output "wheelock_cloudfront_distribution_id" {
  description = "The ID of the Wheelock CloudFront distribution"
  value       = module.wheelock_cloudfront.cloudfront_distribution_id
}

output "wheelock_cloudfront_distribution_arn" {
  description = "The ARN of the Wheelock CloudFront distribution"
  value       = module.wheelock_cloudfront.cloudfront_distribution_arn
}

output "wheelock_cloudfront_domain_name" {
  description = "The domain name of the Wheelock CloudFront distribution"
  value       = module.wheelock_cloudfront.cloudfront_distribution_domain_name
}

output "wheelock_cloudfront_hosted_zone_id" {
  description = "The hosted zone ID for the Wheelock CloudFront distribution"
  value       = module.wheelock_cloudfront.cloudfront_distribution_hosted_zone_id
}

####################
# VPC Origin Outputs
####################
/* output "marketing_alb_vpc_origin_id" {
  description = "The ID of the VPC origin configuration for the Marketing Microsites ALB"
  value       = aws_cloudfront_vpc_origin.marketing_alb_origin.id
} */

####################
# ACM Certificate Outputs
####################
output "stg_wheelock_nrg_com_cert_arn" {
  description = "ARN of the ACM certificate for stg-wheelock.nrg.com"
  value       = aws_acm_certificate.stg_wheelock_nrg_com_cert.arn
}

output "stg_leads_nrg_com_cert_arn" {
  description = "ARN of the ACM certificate for stg-leads.nrg.com"
  value       = aws_acm_certificate.stg_leads_nrg_com_cert.arn
}

####################
# Cache Policy Outputs
####################
output "marketing_microsites_cache_policy_id" {
  description = "The ID of the CloudFront cache policy used by Marketing Microsites"
  value       = aws_cloudfront_cache_policy.marketing_microsites.id
}

output "wheelock_cache_policy_id" {
  description = "The ID of the CloudFront cache policy used by Wheelock"
  value       = aws_cloudfront_cache_policy.wheelock.id
}



####################
# IAM Roles output
####################

output "lambda_runtime_execution_role" {
  description = "The arn of the Lambda Runtime role used by the application"
  value       = module.digital_marketing_lambda_execution_role.role_arn
}

output "lambda_at_edge_execution_role" {
  description = "The arn of the Lambda@Edge execution role used by the application"
  value       = module.lambda_at_edge_execution_role.role_arn
}

# output "lambda_deploy_execution_role" {
#   description = "The arn of the shop Lambda Deploy role used by the application for deploying resources as part of the ADO pipeline"
#   value       = module.digital_marketing_lambda_deploy_role.role_arn
# }

output "ecs_task_execution_role" {
  description = "The arn of the ECS Task execution role used by containers created in ECS tasks"
  value       = module.digital_marketing_ecs_task_execution_role.role_arn
}
