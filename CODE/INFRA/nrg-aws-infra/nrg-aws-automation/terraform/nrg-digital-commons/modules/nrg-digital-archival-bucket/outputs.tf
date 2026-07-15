output "bucket_id" {
  value = aws_s3_bucket.private_bucket.id
  description = "Bucket ID"
}
output "bucket_domain_name" {
  value = aws_s3_bucket.private_bucket.bucket_domain_name
  description = "Bucket Domain Name"
}
output "bucket_regional_domain_name" {
  value = aws_s3_bucket.private_bucket.bucket_regional_domain_name
  description = "Bucket Regional Domain Name"
}
output "arn" {
  value = aws_s3_bucket.private_bucket.arn
  description = "Bucket ARN"
}