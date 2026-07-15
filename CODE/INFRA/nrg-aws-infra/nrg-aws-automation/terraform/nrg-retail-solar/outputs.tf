
####################
# IAM Roles output
####################
output "ec2_iam_role" {
  description = "The arn of the Sitecore ec2 Instance role used by the application"
  value       = module.solar_ec2_iam_role_dev.role_arn
}
