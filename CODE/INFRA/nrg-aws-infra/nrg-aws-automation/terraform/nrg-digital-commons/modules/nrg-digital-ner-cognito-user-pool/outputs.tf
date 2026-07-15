output "id" {
  description = "id of user pool"
  value       = aws_cognito_user_pool.pool.id
}

output "arn" {
  description = "ARN of user pool"
  value       = aws_cognito_user_pool.pool.arn
}