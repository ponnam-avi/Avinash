####################
# AWS access key id for the GoalZero product assets IAM user
####################
output "product_assets_user_access_key_id" {
  description = "AWS access key id for the GoalZero product assets IAM user"
  value       = aws_iam_access_key.nrg_nrgp_gz_prod_product_assets_user_key.id
}

####################
# AWS access key secret for the GoalZero product assets IAM user
####################
output "product_assets_user_access_key_secret" {
  description = "AWS access key secret for the GoalZero product assets IAM user"
  value       = aws_iam_access_key.nrg_nrgp_gz_prod_product_assets_user_key.secret
  sensitive   = true
}
