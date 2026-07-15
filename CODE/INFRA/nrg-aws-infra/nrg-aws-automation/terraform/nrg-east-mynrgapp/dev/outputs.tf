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
  value = values(module.digital_public_api_gateways)[*]["id"]
  description = "Public API Gateway IDs"
}

output "public_api_gateway_domain_names" {
  value = values(module.digital_public_api_gateways)[*]["domain_name"]
  description = "Public API Gateway Domain Names"
}


####################
# WAF ACL output
####################
output "api_gw_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for API Gateway"
  value = length(module.api_gw_waf) > 0 ? one(module.api_gw_waf).waf_acl_arn : null
}

output "nrg_east_mynrgapp_lambda_execution_role_name" {
  value = module.nrg_east_mynrgapp_lambda_execution_role
}

####################
# S3 outputs
####################
output "s3_logs_id" {  
  description = "The name of the s3 bucket for logs"
  value       = one(module.logs_s3[*].bucket_id) 
}
output "s3_digital_ops_assets_id" {  
  description = "The names of the s3 bucket for ops assets"
  value       = one(module.digital_ops_assets_s3[*].bucket_id)
}


output "s3_sam_artifacts_id" {  
  description = "The names of the s3 bucket for sam artifacts"
  value       = one(module.sam-artifacts-s3[*].bucket_id) 
}

output "app_assets_s3" {  
  description = "The names of the s3 bucket for app assets"
  value       = one(module.app_assets_s3[*].bucket_id) 
}

output "nrg_east_mynrgapp_ops_folder" {  
  description = "The name of  ops s3 folder for mynrgapp"
  value       = local.s3_east_mynrgapp_ops_config_folder

}

output "nrg_east_mynrgapp_sam_artifact_folder" {  
  description = "The name of  sam artifact s3 folder for mynrgapp"
  value       = local.sam_bucket_east_mynrgapp_folder_path

}

output "nrg_east_mynrgapp_ses_email_templates_folder" {  
  description = "The name of static assets s3 folder for mynrgapp"
  value       = local.s3_ses_email_templates_folder

}

output "nrg_east_mynrgapp_usage_data_folder" {  
  description = "The name of the usage data s3 folder for mynrgapp"
  value       = local.s3_usage_data_folder

}

output "nrg_east_mynrgapp_registration_requests_folder" {  
  description = "The name of the registration requests s3 folder for mynrgapp"
  value       = local.s3_registration_requests_folder

}

#######################
# Cognito Pool Details
#######################
output "cognito_user_pool_ids" {  
  value = values(module.ner_cognito_user_pools)[*]["id"]
  description = "Cognito User Pool IDs"
}

output "cognito_user_pool_arns" {  
  value = values(module.ner_cognito_user_pools)[*]["arn"]
  description = "Cognito User Pool ARNs"
}

#######################
# VPC Endpoints
#######################
output "api_gw_vpc_endpoint_id" {  
  value = aws_vpc_endpoint.nrg_east_mynrgapp_api_gw_vpc_endpoint.id
  description = "VPC Endpoint ID for API Gateway"
}

output "api_gw_vpc_endpoint_network_interface_ids" {  
  value = aws_vpc_endpoint.nrg_east_mynrgapp_api_gw_vpc_endpoint.network_interface_ids
  description = "VPC Endpoint network interface IDs for API Gateway"
}

output "s3_gw_vpc_endpoint_id" {  
  value = aws_vpc_endpoint.nrg_east_mynrgapp_s3_vpc_endpoint.id
  description = "VPC Endpoint ID for s3 Gateway"
}