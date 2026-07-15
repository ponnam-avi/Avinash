####################
# S3 outputs.
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = module.de_application.s3_sam_bucket_id
}
output "s3_logs_bucket_id" {
  description = "The name of the s3 bucket for logs"
  value       = module.de_application.s3_logs_bucket_id
}
output "s3_ops_bucket_id" {  
  description = "The name of the s3 bucket for digital ops"
  value       = module.de_application.s3_ops_bucket_id
}
output "s3_logs_bucket_domain_name" {  
  description = "The name of the s3 bucket for domain name"
  value       = module.de_application.s3_logs_bucket_domain_name
}
# output "s3_account_static_assets_id" {
#   description = "The name of the s3 bucket for Account appliction assets"
#   value       = length(module.de_application.s3_static_assets_ids) > 0 ? module.de_application.s3_static_assets_ids[0] : ""
  
# }
# output "s3_account2_static_assets_id" {
#   description = "The name of the s3 bucket for Account appliction assets"
#   value       = length(module.de_application.s3_static_assets_ids) > 1 ? module.de_application.s3_static_assets_ids[1] : ""
  
# }
# output "s3_oam_static_assets_id" {
#   description = "The name of the s3 bucket for OAM appliction assets"
#   value       = length(module.de_application.s3_static_assets_ids) > 2 ? module.de_application.s3_static_assets_ids[2] : ""
# }
# output "s3_shop_static_assets_id" {
#   description = "The name of the s3 bucket for Shop appliction assets"
#   value       = length(module.de_application.s3_static_assets_ids) > 3 ? module.de_application.s3_static_assets_ids[3] : ""
  
# }
# output "s3_shop2_static_assets_id" {
#   description = "The name of the s3 bucket for Shop appliction assets"
#   value       = length(module.de_application.s3_static_assets_ids) > 4 ? module.de_application.s3_static_assets_ids[4] : ""
  
# }
# output "s3_signup_tx_static_assets_id" {
#   description = "The name of the s3 bucket for Signup appliction assets"
#   value       = length(module.de_application.s3_static_assets_ids) > 5 ? module.de_application.s3_static_assets_ids[5] : ""
# }

# output "s3_signup2_tx_static_assets_id" {
#   description = "The name of the s3 bucket for Signup2 appliction assets"
#   value       = length(module.de_application.s3_static_assets_ids) > 6 ? module.de_application.s3_static_assets_ids[6] : ""
# }

output "s3_account_static_assets_id" {
  description = "The name of the s3 bucket for Account appliction assets"
  value = try(module.de_application.s3_static_assets_ids_map["account"], "")
}

output "s3_account2_static_assets_id" {
  description = "The name of the s3 bucket for Account appliction assets"
  value = try(module.de_application.s3_static_assets_ids_map["account2"], "")
}

output "s3_oam_static_assets_id" {
  description = "The name of the s3 bucket for OAM appliction assets"
  value = try(module.de_application.s3_static_assets_ids_map["oam"], "")
}

output "s3_shop_static_assets_id" {
  description = "The name of the s3 bucket for Shop appliction assets"
  value = try(module.de_application.s3_static_assets_ids_map["shop"], "")
}

output "s3_shop2_static_assets_id" {
  description = "The name of the s3 bucket for Shop appliction assets"
  value = try(module.de_application.s3_static_assets_ids_map["shop2"], "")
}

output "s3_signup_tx_static_assets_id" {
  description = "The name of the s3 bucket for Signup appliction assets"
  value = try(module.de_application.s3_static_assets_ids_map["signup"], "")
}

output "s3_signup2_tx_static_assets_id" {
  description = "The name of the s3 bucket for Signup appliction assets"
  value = try(module.de_application.s3_static_assets_ids_map["signup2"], "")
}
 
output "s3_signup_east_static_assets_id" {
  description = "The name of the s3 bucket for Signup appliction assets"
  value       = module.de_signup_east_static_assests_s3.bucket_id
}

output "s3_signup2_east_static_assets_id" {
  description = "The name of the s3 bucket for Signup2 appliction assets"
  value       = module.de_signup2_east_static_assests_s3.bucket_id
}
###########

# output "s3_account_static_assets_regional_domain_name" {
#   description = "The name of the s3 bucket for Account appliction assets"
#   value       = length(module.de_application.s3_static_assets_bucket_regional_domain_names) > 0 ? module.de_application.s3_static_assets_bucket_regional_domain_names[0] : ""
  
# }
# output "s3_account2_static_assets_regional_domain_name" {
#   description = "The name of the s3 bucket for Account appliction assets"
#   value       = length(module.de_application.s3_static_assets_bucket_regional_domain_names) > 1 ? module.de_application.s3_static_assets_bucket_regional_domain_names[1] : ""
# }
# output "s3_oam_static_assets_regional_domain_name" {
#   description = "The name of the s3 bucket for OAM appliction assets"
#   value       = length(module.de_application.s3_static_assets_bucket_regional_domain_names) > 2 ? module.de_application.s3_static_assets_bucket_regional_domain_names[2] : ""
# }
# output "s3_shop_static_assets_regional_domain_name" {
#   description = "The name of the s3 bucket for Shop appliction assets"
#   value       = length(module.de_application.s3_static_assets_bucket_regional_domain_names) > 3 ? module.de_application.s3_static_assets_bucket_regional_domain_names[3] : ""
  
# }
# output "s3_shop2_static_assets_regional_domain_name" {
#   description = "The name of the s3 bucket for Shop appliction assets"
#   value       = length(module.de_application.s3_static_assets_bucket_regional_domain_names) > 4 ? module.de_application.s3_static_assets_bucket_regional_domain_names[4] : ""
  
# }
# output "s3_signup_tx_static_assets_regional_domain_name" {
#   description = "The name of the s3 bucket for Signup appliction assets"
#   value       = length(module.de_application.s3_static_assets_bucket_regional_domain_names) > 5 ? module.de_application.s3_static_assets_bucket_regional_domain_names[5] : ""
# }

# output "s3_signup2_tx_static_assets_regional_domain_name" {
#   description = "The name of the s3 bucket for Signup2 appliction assets"
#   value       = length(module.de_application.s3_static_assets_bucket_regional_domain_names) > 6 ? module.de_application.s3_static_assets_bucket_regional_domain_names[6] : ""
# }

output "s3_account_static_assets_regional_domain_name" {
  description = "The name of the s3 bucket for Account appliction assets"
  value = try(module.de_application.s3_static_assets_bucket_regional_domain_names_map["account"], "")
}
output "s3_account2_static_assets_regional_domain_name" {
  description = "The name of the s3 bucket for Account appliction assets"
  value = try(module.de_application.s3_static_assets_bucket_regional_domain_names_map["account2"], "")
}
output "s3_oam_static_assets_regional_domain_name" {
  description = "The name of the s3 bucket for OAM appliction assets"
  value = try(module.de_application.s3_static_assets_bucket_regional_domain_names_map["oam"], "")
}
output "s3_shop_static_assets_regional_domain_name" {
  description = "The name of the s3 bucket for Shop appliction assets"
  value = try(module.de_application.s3_static_assets_bucket_regional_domain_names_map["shop"], "")
}
output "s3_shop2_static_assets_regional_domain_name" {
  description = "The name of the s3 bucket for Shop appliction assets"
  value = try(module.de_application.s3_static_assets_bucket_regional_domain_names_map["shop2"], "")
}
output "s3_signup_tx_static_assets_regional_domain_name" {
  description = "The name of the s3 bucket for Shop appliction assets"
  value = try(module.de_application.s3_static_assets_bucket_regional_domain_names_map["signup"], "")
}
output "s3_signup2_tx_static_assets_regional_domain_name" {
  description = "The name of the s3 bucket for Signup appliction assets"
  value = try(module.de_application.s3_static_assets_bucket_regional_domain_names_map["signup2"], "")
}

output "s3_signup_east_static_assets_regional_domain_name" {
  description = "The name of the s3 bucket for Signup appliction assets"
  value       = module.de_signup_east_static_assests_s3.bucket_regional_domain_name
}

output "s3_signup2_east_static_assets_regional_domain_name" {
  description = "The name of the s3 bucket for Signup2 appliction assets"
  value       = module.de_signup2_east_static_assests_s3.bucket_regional_domain_name
}

####################
# SQS outputs
####################

# output "forgot_username_queue_name" {
#   value       = module.forgot_username_queue.queue_name
#   description = "Name of the queue created"
# }

# output "forgot_username_queue_arn" {
#   value       = module.forgot_username_queue.queue_arn
#   description = "ARN of the queue created"
# }

# output "forgot_username_queue_dlq_name" {
#   value       = module.forgot_username_queue.dead_letter_queue_name
#   description = "Name of the dead letter queue created"
# }

# output "forgot_username_queue_dlq_arn" {
#   value       = module.forgot_username_queue.dead_letter_queue_arn
#   description = "ARN of the dead letter queue created"
# }


####################
# IAM Roles output
####################
output "lambda_runtime_execution_role" {
  description = "The arn of the OE Lambda Runtime role used by the application"
  value       = module.de_application.app_lambda_execution_role_arn
}

output "lambda_deploy_execution_role" {
  description = "The arn of the OE Lambda Deploy role used by the application for deploying resources as part of the ADO pipeline"
  value       = module.de_application.app_lambda_deploy_role_arn
}

####################
# API Gateway outputs
####################
output "oam_public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway for OAM APIs."
  value       = length(module.de_application.api_gateway_ids) > 0 ? module.de_application.api_gateway_ids[0] : ""
}

output "oam_public_api_gateway_custom_domain" {
  description = "The custom domain for the public API Gateway for OAM APIs."
  value       = length(module.de_application.api_gateway_domain_names) > 0 ? module.de_application.api_gateway_domain_names[0] : ""
}

output "oe_public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway for OE APIs."
  value       = length(module.de_application.api_gateway_ids) > 1 ? module.de_application.api_gateway_ids[1] : ""
}

output "oe_public_api_gateway_custom_domain" {
  description = "The custom domain for the public API Gateway for OE APIs."
  value       = length(module.de_application.api_gateway_domain_names) > 1 ? module.de_application.api_gateway_domain_names[1] : ""
}

####################
# WAF ACL output
####################
output "api_gw_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for Shop API Gateway"
  value       = module.de_application.api_gateway_waf_acl_arn
}

####################
# VPC Security Group outputs
####################
output "app_security_group_id" {
  description = "The id of the App security group"
  value       = module.de_application.app_security_group_id
}

####################
# CloudFront outputs
####################
# output "account_cloudfront_distribution_domain_name" {
#   description = "The domain name of the CloudFront distribution"
#   value       = length(module.de_application.cloudfront_distribution_domain_names) > 0 ? module.de_application.cloudfront_distribution_domain_names[0] : ""
# }
# output "account2_cloudfront_distribution_domain_name" {
#   description = "The domain name of the CloudFront distribution"
#   value       = length(module.de_application.cloudfront_distribution_domain_names) > 1 ? module.de_application.cloudfront_distribution_domain_names[1] : ""
# }
# output "oam_cloudfront_distribution_domain_name" {
#   description = "The domain name of the CloudFront distribution"
#   value       = length(module.de_application.cloudfront_distribution_domain_names) > 2 ? module.de_application.cloudfront_distribution_domain_names[2] : ""
# }
# output "shop_site_domain_name_cloudfront_distribution_domain_name" {
#   description = "The domain name of the CloudFront distribution"
#   value       = length(module.de_application.cloudfront_distribution_domain_names) > 3 ? module.de_application.cloudfront_distribution_domain_names[3] : ""
# }
# output "shop2_site_domain_name_cloudfront_distribution_domain_name" {
#   description = "The domain name of the CloudFront distribution"
#   value       = length(module.de_application.cloudfront_distribution_domain_names) > 4 ? module.de_application.cloudfront_distribution_domain_names[4] : ""
# }
# output "signup_cloudfront_distribution_domain_name" {
#   description = "The domain name of the CloudFront distribution"
#   value       = length(module.de_application.cloudfront_distribution_domain_names) > 5 ? module.de_application.cloudfront_distribution_domain_names[5] : ""
# }

# output "signup2_cloudfront_distribution_domain_name" {
#   description = "The domain name of the CloudFront distribution"
#   value       = length(module.de_application.cloudfront_distribution_domain_names) > 6 ? module.de_application.cloudfront_distribution_domain_names[6] : ""
# }

# output "account_cloudfront_distribution_arn" {
#   description = "The arn of the CloudFront distribution"
#   value       = length(module.de_application.cloudfront_distribution_arns) > 0 ? module.de_application.cloudfront_distribution_arns[0] : ""
# }
# output "account2_cloudfront_distribution_arn" {
#   description = "The arn of the CloudFront distribution"
#   value       = length(module.de_application.cloudfront_distribution_arns) > 1 ? module.de_application.cloudfront_distribution_arns[1] : ""
# }
# output "oam_cloudfront_distribution_arn" {
#   description = "The arn of the CloudFront distribution"
#   value       = length(module.de_application.cloudfront_distribution_arns) > 2 ? module.de_application.cloudfront_distribution_arns[2] : ""
# }
# output "shop_cloudfront_distribution_arn" {
#   description = "The arn of the CloudFront distribution"
#   value       = length(module.de_application.cloudfront_distribution_arns) > 3 ? module.de_application.cloudfront_distribution_arns[3] : ""
# }
# output "shop2_cloudfront_distribution_arn" {
#   description = "The arn of the CloudFront distribution"
#   value       = length(module.de_application.cloudfront_distribution_arns) > 4 ? module.de_application.cloudfront_distribution_arns[4] : ""
# }
# output "signup_cloudfront_distribution_arn" {
#   description = "The arn of the CloudFront distribution"
#   value       = length(module.de_application.cloudfront_distribution_arns) > 5 ? module.de_application.cloudfront_distribution_arns[5] : ""
# }

# output "signup2_cloudfront_distribution_arn" {
#   description = "The arn of the CloudFront distribution"
#   value       = length(module.de_application.cloudfront_distribution_arns) > 6 ? module.de_application.cloudfront_distribution_arns[6] : ""
# }

output "account_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value = try(module.de_application.cloudfront_distribution_domain_names_map["account"], "")
}
output "account2_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value = try(module.de_application.cloudfront_distribution_domain_names_map["account2"], "")
}
output "oam_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value = try(module.de_application.cloudfront_distribution_domain_names_map["oam"], "")
}
output "shop_site_domain_name_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value = try(module.de_application.cloudfront_distribution_domain_names_map["shop"], "")
}
output "shop2_site_domain_name_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value = try(module.de_application.cloudfront_distribution_domain_names_map["shop2"], "")
}
output "signup_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value = try(module.de_application.cloudfront_distribution_domain_names_map["signup"], "")
}
output "signup2_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value = try(module.de_application.cloudfront_distribution_domain_names_map["signup2"], "")
}


output "account_cloudfront_distribution_arn" {
  description = "The arn of the CloudFront distribution"
  value = try(module.de_application.cloudfront_distribution_arns_map["account"], "")
}
output "account2_cloudfront_distribution_arn" {
  description = "The arn of the CloudFront distribution"
  value = try(module.de_application.cloudfront_distribution_arns_map["account2"], "")
}
output "oam_cloudfront_distribution_arn" {
  description = "The arn of the CloudFront distribution"
  value = try(module.de_application.cloudfront_distribution_arns_map["oam"], "")
}
output "shop_cloudfront_distribution_arn"{
  description = "The arn of the CloudFront distribution"
  value = try(module.de_application.cloudfront_distribution_arns_map["shop"], "")
}
output "shop2_cloudfront_distribution_arn" {
  description = "The arn of the CloudFront distribution"
  value = try(module.de_application.cloudfront_distribution_arns_map["shop2"], "")
}
output "signup_cloudfront_distribution_arn"{
  description = "The arn of the CloudFront distribution"
  value = try(module.de_application.cloudfront_distribution_arns_map["signup"], "")
}
output "signup2_cloudfront_distribution_arn"{
  description = "The arn of the CloudFront distribution"
  value = try(module.de_application.cloudfront_distribution_arns_map["signup2"], "")
}

output "admin_creds_secret_name" {
  description = "The name of the secret for Admin credentials in secrets manager"
  value       = module.de_application.admin_creds_secret_name
}

output "app_common_creds_secret_name" {
  description = "The name of the secret for Common Application credentials in secrets manager"
  value       = module.de_application.app_common_creds_secret_name
}

output "app_jwt_creds_secret_name" {
  description = "The name of the secret for Application JWT credentials in secrets manager"
  value       = module.de_application.app_jwt_creds_secret_name
}

output "lae_add_security_headers_qualified_arns" {
  value = values(module.lae_add_security_headers)[*]["qualified_arn"]
  description = "Lambda at Edge qualified arn for lae_add_security_headers"
}

output "lae_maintenance_and_redirects_qualified_arns" {
  value = values(module.lae_maintenance_and_redirects)[*]["qualified_arn"]
  description = "Lambda at Edge qualified arn for lae_maintenance_and_redirects"
}

output "lae_index_rewrite_qualified_arns" {
  value = values(module.lae_index_rewrite)[*]["qualified_arn"]
  description = "Lambda at Edge qualified arn for lae_index_rewrite"
}

####################
# VPC gateway Endpoint ids
####################
output "s3_vpc_gateway_endpoint_id" {
  description = "S3 Gateway VPC Endpoint ID"
  value       = module.de_application.s3_vpc_gateway_endpoint_id
}
####################
# Codedeploy outputs
####################
output "codedeploy_app_arn" {
  description = "The ARN of the AWS CodeDeploy application."
  value       = aws_codedeploy_app.de_fireengine_web.arn
}
output "codedeploy_web_deployment_group_arn" {
  description = "The ARN of the CodeDeploy deployment group for Fireengine Web."
  value       = aws_codedeploy_deployment_group.fireengine_web_deployment_group.arn
}
output "codedeploy_cruncher_deployment_group_arn" {
  description = "The ARN of the CodeDeploy deployment group for Fireengine Cruncher."
  value       = aws_codedeploy_deployment_group.fireengine_cruncher_deployment_group.arn
}