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
output "lambda_runtime_execution_role" {
  description = "The arn of the Data Marketplace Lambda Runtime role used by the application"
  value       = module.nrg_datalake_data_marketplace_lambda_execution_role_stage.role_arn
}

output "sagemaker_model_role" {
  description = "The arn of the Data Marketplace Sagemaker Model role used by the application"
  value       = module.nrg_datalake_data_marketplace_sagemaker_model_role_stage.role_arn
}

####################
# API Gateway outputs
####################
output "public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway."
  value       = aws_api_gateway_rest_api.nrg_datalake_stage_data_marketplace_api_gw.id
}

output "public_api_gateway_custom_domain" {
  description = "The custom domain for the public API gateay"
  value       = aws_api_gateway_domain_name.nrg_datalake_stage_data_marketplace_api_gw_domain.domain_name
}


####################
# WAF ACL output
####################
output "waf_acl_arn_regional" {
  description = "The ARN of the WAF WebACL - REGIONAL"
  value       = module.nrg_datalake_stage_data_marketplace_waf_api_gw.waf_acl_arn
}

output "waf_acl_arn_cloudfront" {
  description = "The ARN of the WAF WebACL - CLOUDFRONT"
  value       = module.nrg_datalake_stage_data_marketplace_waf_cloudfront.waf_acl_arn
}

####################
# Elastic Search outputs
####################
output "elastic_search_endpoint" {
  description = "The elastic search domain specific endpoint"
  value       = aws_elasticsearch_domain.data_marketplace_es.endpoint
}

####################
# S3 outputs
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = data.terraform_remote_state.nrg_datalake_stage_infrastructure_workspace.outputs.s3_sam_bucket_id
}

output "s3_www_static_assets_bucket_id" {
  description = "The name of the s3 bucket to store static assets for www site"
  value       = aws_s3_bucket.nrg_datalake_stage_data_marketplace_static_assets.id
}

output "s3_nlp_sagemaker_bucket_id" {
  description = "The name of the s3 bucket to store model for nlp sagemaker"
  value       = aws_s3_bucket.nrg_datalake_stage_data_marketplace_nlp_sagemaker.id
}

####################
# VPC Security Group outputs
####################
output "app_security_group" {
  description = "The id of the App security group"
  value       = aws_security_group.data_marketplace_stage_app_sg.id
}

output "elastic_search_security_group" {
  description = "The ID of the elastic search security group"
  value       = aws_security_group.data_marketplace_stage_es_sg.id
}

####################
# VPC Subnet outputs
####################
output "data_marketplace_search_subnets" {
  description = "Map of Data Marketplace Search subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.nrg_datalake_stage_infrastructure_workspace.outputs.data_marketplace_search_subnets
}

output "data_marketplace_app_subnets" {
  description = "Map of Data Marketplace App subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.nrg_datalake_stage_infrastructure_workspace.outputs.data_marketplace_app_subnets
}
