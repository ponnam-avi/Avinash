output "cognito_user_pool_id" {
  description = "The ID of the AWS Cognito User Pool."
  value       = aws_cognito_user_pool.cognito_user_pool.id
}

output "cognito_user_pool_arn" {
  description = "The ARN of the AWS Cognito User Pool."
  value       = aws_cognito_user_pool.cognito_user_pool.arn
}

output "cognito_user_pool_client_id" {
  description = "The ID of the created Cognito user pool client."
  value       = one(aws_cognito_user_pool_client.cognito_user_pool_client[*])   
}