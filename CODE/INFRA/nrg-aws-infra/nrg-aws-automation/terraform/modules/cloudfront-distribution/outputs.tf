output "cf_domain_name" {
  description = "Domain name of CloudFront Distribution"
  value       = aws_cloudfront_distribution.s3_distribution.domain_name
}

output "cf_distribution_id" {
  description = "The ID of the CloudFront Distribution"
  value       = aws_cloudfront_distribution.s3_distribution.id
}

output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store static assets for CloudFront"
  value       = aws_s3_bucket.bucket.id
}
