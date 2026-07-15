output "role_name" {
  value       = aws_iam_role.this.name
  description = "Name of the role created"
}

output "role_arn" {
  value       = aws_iam_role.this.arn
  description = "ARN of the role created"
}

output "id" {
  value       = aws_iam_role.this.id
  description = "id of the role created"
}

