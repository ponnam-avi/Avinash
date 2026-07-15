####################
# Project Name
####################
output "project_name" {
  description = "The name of the project, defined in locals"
  value       = local.project
}

####################
# S3 outputs
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = data.terraform_remote_state.infrastructure_de_canada_dev.outputs.s3_sam_bucket_id
}

output "s3_shop_dep_static_assets_id" {
  description = "The name of the s3 bucket for shop DEP (Deregulated) appliction assets"
  value       = aws_s3_bucket.de_canada_dev_shop_dep_static_assets.id
}
output "s3_shop_ders_static_assets_id" {
  description = "The name of the s3 bucket for shop DERS (Regulated) appliction assets"
  value       = aws_s3_bucket.de_canada_dev_shop_ders_static_assets.id
}
output "s3_account_static_assets_id" {
  description = "The name of the s3 bucket for account appliction assets"
  value       = aws_s3_bucket.de_canada_dev_account_static_assets.id
}

output "s3_logs_bucket_id" {
  description = "The name of the s3 bucket for Cloudfront logs"
  value       = aws_s3_bucket.de_canada_dev_logs.id
}

output "s3_de_canada_dev_digital_ops_assets_bucket_id" {
  description = "The name of the s3 bucket to store operational assets"
  value       = aws_s3_bucket.de_canada_dev_digital_ops_assets.id
}

output "s3_de_canada_open_search_bucket_id" {  
  description = "The name of the s3 bucket for open search "
  value       = one(module.de_canada_open_search_s3[*].bucket_id)
}

output "sam_bucket_mobile_api_folder_path" {
  description = "The name of Mobile API folder in SAM Artifacts bucket"
  value       = local.sam_bucket_de_canada_mobile_api_folder_path
}

output "s3_business_report_assets_bucket_id" {
  value       = module.de_canada_dev_business_report_assets.bucket_id
  description = "The name of the s3 bucket for business report assets"
}
 
output "s3_business_report_assets_bucket_arn" {
  value       = module.de_canada_dev_business_report_assets.arn	
  description = "The ARN of the s3 bucket for business report assets"
}

####################
# VPC Security Group outputs
####################
output "app_security_group" {
  description = "The id of the App security group"
  value       = aws_security_group.de_canada_applb_sg.id
}

output "de_canada_ecs_tasks_security_group" {
  description = "The id of the ECS tasks security group"
  value       = aws_security_group.de_canada_ecs_tasks_sg.id
}


####################
# VPC Subnet outputs
####################
output "app_subnets" {
  description = "Map of Application subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.infrastructure_de_canada_dev.outputs.lambda_subnets
}

####################
# ALB Subnet outputs
####################
output "alb_subnets" {
  description = "Map of Application subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.infrastructure_de_canada_dev.outputs.privatealb_subnets
}

####################
# ECS Subnet outputs
####################
output "ecs_subnets" {
  description = "Map of Application subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.infrastructure_de_canada_dev.outputs.ecs_subnets
}

####################
# Cognito outputs
####################
output "cognito_ders_user_pool_id" {
  description = "The id of the Cognito user pool for DERS"
  value       = aws_cognito_user_pool.de_canada_ders_user_pool.id
}

output "cognito_ders_user_pool_client_id" {
  description = "The id of the Cognito user pool client for DERS"
  value       = aws_cognito_user_pool_client.de_canada_ders_user_pool_client.id
}

output "cognito_dep_user_pool_id" {
  description = "The id of the Cognito user pool for DEP"
  value       = aws_cognito_user_pool.de_canada_dep_user_pool.id
}

output "cognito_dep_user_pool_client_id" {
  description = "The id of the Cognito user pool client for DEP"
  value       = aws_cognito_user_pool_client.de_canada_dep_user_pool_client.id
}

####################
# IAM Roles output
####################
output "lambda_runtime_execution_role" {
  description = "The arn of the shop Lambda Runtime role used by the application"
  value       = module.de_canada_dev_lambda_execution_role.role_arn
}

output "lambda_deploy_execution_role" {
  description = "The arn of the shop Lambda Deploy role used by the application for deploying resources as part of the ADO pipeline"
  value       = module.de_canada_dev_lambda_deploy_role.role_arn
}

output "ecs_task_execution_role" {
  description = "The arn of the ECS Task execution role used by containers created in ECS tasks"
  value       = module.de_canada_ecs_task_execution_role.role_arn
}

####################
# API Gateway outputs
####################
output "shop_public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway for shop APIs."
  value       = aws_api_gateway_rest_api.de_canada_dev_shop_api_gw.id
}

output "shop_public_api_gateway_custom_domain" {
  description = "The custom domain for the public API Gateway for shop APIs."
  value       = aws_api_gateway_domain_name.de_canada_dev_shop_api_gw_domain.domain_name
}

output "account_public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway for account APIs."
  value       = aws_api_gateway_rest_api.de_canada_dev_account_api_gw.id
}

output "account_public_api_gateway_custom_domain" {
  description = "The custom domain for the public API Gateway for account APIs."
  value       = aws_api_gateway_domain_name.de_canada_dev_account_api_gw_domain.domain_name
}

output "mobile_public_api_gateway_ids" {
  value       = values(module.de_canada_mobile_apis_public_apigw)[*]["id"]
  description = "Mobile Public API Gateway IDs"
}

output "mobile_api_gateway_domain" {
  value       = values(module.de_canada_mobile_apis_public_apigw)[*]["domain_name"]
  description = "DE Canada Public API Gateway Domain Names"
}

####################
# CloudFront outputs
####################
output "shop_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value       = module.de_canada_dev_shop_cloudfront.cloudfront_distribution_domain_name
}

output "account_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value       = module.de_canada_account_dev_cloudfront.cloudfront_distribution_domain_name
}

####################
# WAF ACL output
####################
output "shop_api_gw_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for shop API Gateway"
  value       = module.de_canada_dev_shop_api_gw_waf.waf_acl_arn
}

output "account_api_gw_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for account API Gateway"
  value       = module.de_canada_dev_account_api_gw_waf.waf_acl_arn
}

output "mobile_api_gw_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for mobile API Gateway"
  value       = length(module.mobile_api_gw_waf) > 0 ? one(module.mobile_api_gw_waf).waf_acl_arn : null
}
####################
# ACM DNS Validation outputs
####################
output "acm_domain_validation_options_shop_www" {
  description = "DNS validation options for certificate registered in ACM for shop WWW"
  value       = aws_acm_certificate.de_canada_dev_shop_www_cert.domain_validation_options
}

output "acm_domain_validation_options_shop_api" {
  description = "DNS validation options for certificate registered in ACM for shop API"
  value       = aws_acm_certificate.de_canada_dev_shop_api_gw_cert.domain_validation_options
}

output "acm_domain_validation_options_account_www" {
  description = "DNS validation options for certificate registered in ACM for account WWW"
  value       = aws_acm_certificate.de_canada_dev_account_www_cert.domain_validation_options
}

output "acm_domain_validation_options_account_api" {
  description = "DNS validation options for certificate registered in ACM for account API"
  value       = aws_acm_certificate.de_canada_dev_account_api_gw_cert.domain_validation_options
}

####################
# CloudWatch Log group ARN for DE Canada apps
####################
output "de_canada_log_group_arn" {
  description = "CloudWatch Log group ARN"
  value       = aws_cloudwatch_log_group.de_canada_cloudwatch_log_group.arn
}

####################
# ECS Cluster Outputs
####################
output "de_canada_nrg_spec_svc_ecs_cluster_arn" {
  value = aws_ecs_cluster.de_canada_nrg_spec_svc_ecs_cluster.id
}

####################
# ALB Outputs
####################
output "de_canada_dev_alb_arn" {
  value = aws_alb.de_canada_dev_nrg_spec_svc_alb.id
}
output "de_canada_dev_alb_domain" {
  value = aws_alb.de_canada_dev_nrg_spec_svc_alb.dns_name
}
output "de_canada_dev_alb_target_group_arn" {
  value = aws_lb_target_group.de_canada_dev_nrg_spec_svc_tg.id
}

output "de_canada_dev_alb_spec_services_target_groups_arn" {
  value = values(aws_lb_target_group.de_canada_dev_nrg_spec_svcs_tg)[*].id
}

output "de_canada_dev_alb_listener_arn" {
  value = aws_lb_listener.de_canada_dev_nrg_spec_svc_http_listener.id
}

output "de_canada_dev_alb_listener" {
  value = aws_lb_listener.de_canada_dev_nrg_spec_svc_http_listener
}

####################
# RDS outputs
####################
output "rds_cluster_endpoint" {
  description = "The endpoint that you can use to connect to the RDS cluster. "
  value       = aws_rds_cluster.oe_rds_cluster.endpoint
}

####################
# OpenSearch Subnet outputs
####################
output "opensearch_subnets" {
  description = "Map of Application subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.infrastructure_de_canada_dev.outputs.cache_subnets
}


####################
# OpenSearch outputs
####################
output "opensearch_secret_name" {
  description = "The name of the secret for OpenSearch entry in secrets manager"
  value       = aws_secretsmanager_secret.oe_aos_creds_secret.id
}

output "opensearch_endpoint" {
  description = "The opensearch domain specific endpoint"
  value       = aws_opensearch_domain.oe_aos.endpoint
}

output "opensearch_security_group_id" {
  description = "The ID of the elastic search security group"
  value       = aws_security_group.oe_os_sg.id
}

####################
# SQS outputs
####################

output "online_enrollment_queue_name" {
  value       = module.online_enrollment_queue.queue_name
  description = "Name of the queue created"
}

output "online_enrollment_queue_arn" {
  value       = module.online_enrollment_queue.queue_arn
  description = "ARN of the queue created"
}

output "online_enrollment_queue_dlq_name" {
  value       = module.online_enrollment_queue.dead_letter_queue_name
  description = "Name of the dead letter queue created"
}

output "online_enrollment_queue_dlq_arn" {
  value       = module.online_enrollment_queue.dead_letter_queue_arn
  description = "ARN of the dead letter queue created"
}

output "online_enrollment_queue_url" {
  value       = module.online_enrollment_queue.queue_url
  description = "The URL for the created Amazon SQS queue"
}

output "online_enrollment_dlq_url" {
  value       = module.online_enrollment_queue.dead_letter_queue_url
  description = "The URL for the created Amazon SQS queue"
}

output "offline_enrollment_queue_name" {
  value       = module.offline_enrollment_queue.queue_name
  description = "Name of the queue created"
}

output "offline_enrollment_queue_arn" {
  value       = module.offline_enrollment_queue.queue_arn
  description = "ARN of the queue created"
}

output "offline_enrollment_queue_dlq_name" {
  value       = module.offline_enrollment_queue.dead_letter_queue_name
  description = "Name of the dead letter queue created"
}

output "offline_enrollment_queue_dlq_arn" {
  value       = module.offline_enrollment_queue.dead_letter_queue_arn
  description = "ARN of the dead letter queue created"
}

output "offline_enrollment_queue_url" {
  value       = module.offline_enrollment_queue.queue_url
  description = "The URL for the created Amazon SQS queue"
}

output "offline_enrollment_dlq_url" {
  value       = module.offline_enrollment_queue.dead_letter_queue_url
  description = "The URL for the created Amazon SQS queue"
}

output "mobile_alerts_queue_name" {
  value       = module.online_enrollment_queue.queue_name
  description = "Name of the queue created"
}

output "mobile_alerts_queue_arn" {
  value       = module.online_enrollment_queue.queue_arn
  description = "ARN of the queue created"
}

output "mobile_alerts_queue_dlq_name" {
  value       = module.online_enrollment_queue.dead_letter_queue_name
  description = "Name of the dead letter queue created"
}

output "mobile_alerts_queue_dlq_arn" {
  value       = module.online_enrollment_queue.dead_letter_queue_arn
  description = "ARN of the dead letter queue created"
}

output "mobile_alerts_queue_url" {
  value       = module.online_enrollment_queue.queue_url
  description = "The URL for the created Amazon SQS queue"
}

output "mobile_alerts_dlq_url" {
  value       = module.online_enrollment_queue.dead_letter_queue_url
  description = "The URL for the created Amazon SQS queue"
}
####################
# SNS outputs
####################

output "oe_index_topic_name" {
  value       = module.index_search_sns.topic_name
  description = "Name of the SNS topic created"
}

output "oe_index_topic_arn" {
  value       = module.index_search_sns.topic_arn
  description = "ARN of the SNS topic created"
}

output "oe_ops_topic_name" {
  value       = module.oe_ops_sns.topic_name
  description = "Name of the SNS topic created"
}

output "oe_ops_topic_arn" {
  value       = module.oe_ops_sns.topic_arn
  description = "ARN of the SNS topic created"
}
