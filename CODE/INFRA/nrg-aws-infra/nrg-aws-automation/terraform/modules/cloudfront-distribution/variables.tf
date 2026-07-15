variable "s3_bucket_prefix" {
  description = "Prefix to use for the s3 bucket"
  type        = string
}

variable "site" {
  description = "Name of site, i.e. credera-www"
  type        = string
}

variable "aws_account" {
  description = "Name of the AWS account"
  type        = string
}

variable "environment" {
  description = "Environment type"
  type        = string
}

variable "site_domain_names" {
  description = "Domain name of the site to create in CloudFront Distribution"
  type        = list(string)
}

variable "certificate_arn" {
  description = "ARN of the ACM certificate to associate to the CloudFront distribution"
  type        = string
}

variable "waf_acl_id" {
  description = "The ID of the WAF ACL that is created in the WAF module"
  type        = string
}
