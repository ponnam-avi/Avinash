####################
# Project Name
####################
output "project_name" {
  description = "The name of the project, defined in locals"
  value       = local.project
}

####################
# S3 bucket for OAM portals static assets
####################
output "s3_static_assets_bucket_id" {
  description = "The name of the s3 bucket to store static assets for OAM portals"
  value       = aws_s3_bucket.nrg_nrgp_oam_dev_static_assets_bucket.id
}

####################
# API Gateway IDs for the agent APIs
####################
output "agent_api_gateway_ids" {
  description = "IDs of the agent API Gateways"
  value       = {for stack, api in aws_api_gateway_rest_api.nrg_nrgp_oam_dev_agent_api_gateway: stack => api.id}
}
output "portal_api_gateway_ids" {
  description = "IDs of the portal API Gateways"
  value       = {for stack, api in aws_api_gateway_rest_api.nrg_nrgp_oam_dev_portal_api_gateway: stack => api.id}
}
output "payment_api_gateway_ids" {
  description = "IDs of the payment API Gateways"
  value       = {for stack, api in aws_api_gateway_rest_api.nrg_nrgp_oam_dev_payment_api_gateway: stack => api.id}
}
