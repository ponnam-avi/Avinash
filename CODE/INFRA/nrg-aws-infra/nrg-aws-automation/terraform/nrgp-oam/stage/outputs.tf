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
  value       = aws_s3_bucket.nrg_nrgp_oam_stage_static_assets_bucket.id
}

####################
# API Gateway ID for the agent API
####################
output "agent_api_gateway_id" {
  description = "ID of the agent API Gateway"
  value       = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_agent_api_gateway.id
}
