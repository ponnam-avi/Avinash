####################
# Project Name
####################
output "project_name" {
  description = "The name of the project, defined in locals"
  value       = local.project
}

####################
# API Gateways output
####################
output "public_api_gateway_ids" {
  value       = values(module.digital_public_api_gateways)[*]["id"]
  description = "Public API Gateway IDs"
}
output "public_api_gateway_domain_names" {
  value       = values(module.digital_public_api_gateways)[*]["domain_name"]
  description = "Public API Gateway Domain Names"
}

####################
# API Gateway outputs
####################
output "private_api_gateway_ids" {
  description = "Private API Gateway IDs"
  value       = values(aws_api_gateway_rest_api.digital_private_api_gateways)[*]["id"]
}


####################
# S3 outputs
####################
output "s3_digital_api_auth_captures_bucket_id" {
  description = "The name of the s3 bucket for auth cpatures"
  value       = one(module.digital_api_auth_captures_s3[*].bucket_id)
}
output "s3_digital_api_plan_documents_id" {
  description = "The names of the s3 bucket for plan documents"
  value       = one(module.digital_api_plan_documents_s3[*].bucket_id)
}
output "oe_api_sam_artifacts_folder_path" {
  description = "The name of OE API folder in SAM Artifacts bucket"
  value       = local.sam_bucket_oe_folder_path
}
output "alt_sales_api_sam_artifacts_folder_path" {
  description = "The name of ALT SALES API folder in SAM Artifacts bucket"
  value       = local.sam_bucket_alt_sales_folder_path
}
output "vpp_sam_artifacts_folder_path" {
  description = "The name of VPP folder in SAM Artifacts bucket"
  value       = local.sam_bucket_vpp_folder_path
}

output "sam_bucket_mobile_api_folder_path" {
  description = "The name of Mobile API folder in SAM Artifacts bucket"
  value       = local.sam_bucket_mobile_api_folder_path
}

output "sam_bucket_sms_api_folder_path" {
  description = "The name of SMS API folder in SAM Artifacts bucket"
  value       = local.sam_bucket_sms_api_folder_path
}

output "paybank_sam_artifacts_folder_path" {  
  description = "The name of paybank folder in SAM Artifacts bucket"
  value       = local.sam_bucket_paybank_folder_path
}

output "s3_mobile_api_assets_bucket_id" {
  description = "The names of the s3 bucket for mobile api assets"
  value       = one(module.mobile_api_s3[*].bucket_id)
}

output "s3_ops_assets_bucket_id" {  
  description = "The names of the s3 bucket for ops assets"
  value       = one(module.digital_ops_assets_s3[*].bucket_id)
}

output "s3_logs_bucket_id" {  
  description = "The names of the s3 bucket for logs"
  value       = one(module.digital_logs_s3[*].bucket_id)
}

output "s3_paybank_static_assets_bucket_id" {  
  description = "The names of the s3 bucket for static assets"
  value       = one(module.paybank_static_assets_s3[*].bucket_id)
}

output "s3_sms_api_assets_bucket_id" {
  description = "The names of the s3 bucket for sms api assets"
  value       = one(module.sms_api_s3[*].bucket_id)
}



####################
# WAF ACL output
####################
output "oe_api_gw_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for Shop API Gateway"
  value       = length(module.api_gw_waf) > 0 ? one(module.api_gw_waf).waf_acl_arn : null
}
output "api_gw_vpc_endpoint_network_interface_ids_data" {
  value = data.aws_network_interface.api_gw_vpc_endpoint_network_interface_ids_data
}

output "sam_bucket_digital_api_folder_path" {
  description = "The name of Digital API folder in SAM Artifacts bucket"
  value       = local.sam_bucket_digital_api_folder_path
}

output "digital_cloudfront_wafv2_acl_arn" {
  value = module.digital_cloudfront_wafv2_acl.waf_acl_arn
  description = "Web ACL ARN for Digital CloudFronts"
}
output "digital_regional_wafv2_acl_arn" {
  value = module.digital_regional_wafv2_acl.waf_acl_arn
  description = "Web ACL ARN for Digital Regional resources"
}

output "digital_prelive_cloudfront_wafv2_acl_arn" {
  value = module.digital_prelive_cloudfront_wafv2_acl.waf_acl_arn
  description = "Web ACL ARN for Digital Prelive CloudFront resources"
}


####################
# ECS Cluster Outputs
####################
output "nrg_spec_svc_ecs_cluster" {
  value = aws_ecs_cluster.nrg_spec_svc_ecs_cluster.id
}

####################
# ALB Outputs
####################
output "nrg_spec_alb_arn" {
  value = aws_alb.nrg_spec_alb.id
}
output "nrg_spec_alb_domain" {
  value = aws_alb.nrg_spec_alb.dns_name
}
output "nrg_spec_alb_target_group_arn" {
  value = aws_lb_target_group.nrg_spec_tg.id
}
output "nrg_spec_alb_services_target_groups_arn" {
  value = values(aws_lb_target_group.nrg_spec_svcs_tg)[*].id
}
output "nrg_spec_alb_listener_arn" {
  value = aws_lb_listener.nrg_spec_svc_http_listener.id
}
output "nrg_spec_alb_listener" {
  value = aws_lb_listener.nrg_spec_svc_http_listener
}

output "suspicious_login_queue_name" {
  value       = module.suspicious_login_processing_queue.queue_name
  description = "Name of the queue created"
}

output "suspicious_login_queue_name_arn" {
  value       = module.suspicious_login_processing_queue.queue_arn
  description = "ARN of the queue created"
}

output "suspicious_login_queue_name_url" {
  value       = module.suspicious_login_processing_queue.queue_url
  description = "The URL for the created Amazon SQS queue"
}

output "suspicious_login_dlq_name_dlq_name" {
  value       = module.suspicious_login_processing_queue.dead_letter_queue_name
  description = "Name of the dead letter queue created"
}

output "suspicious_login_dlq_name_dlq_arn" {
  value       = module.suspicious_login_processing_queue.dead_letter_queue_arn
  description = "ARN of the dead letter queue created"
}

output "suspicious_login_dlq_name_dlq_url" {
  value       = module.suspicious_login_processing_queue.dead_letter_queue_url
  description = "The URL for the created Amazon SQS queue"
}

output "nrg_aiops_investigation_role_arn" {
  description = "ARN of the NRG CloudWatch AI Ops Investigation Role"
  value       = module.nrg_aiops_investigation_role.role_arn
}

output "nrg_aiops_investigation_role_name" {
  description = "Name of the NRG CloudWatch AI Ops Investigation Role"
  value       = module.nrg_aiops_investigation_role.role_name
}
