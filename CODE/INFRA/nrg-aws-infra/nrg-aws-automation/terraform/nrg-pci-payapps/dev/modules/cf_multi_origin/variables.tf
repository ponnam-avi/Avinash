variable "aliases" {
  type        = list(string)
  description = "List of site domain names for the cloudfront"
}

variable "comment" {
  type        = string
  description = "Description/Comment for the cloudfront"
}
variable "default_root" {
  type        = string
  description = "Filename for the default root"
  default     = "index.html"
}
variable "price_class" {
  type        = string
  description = "Price Class for the cloudfront"
  default     = "PriceClass_100"
}
variable "waf_acl_arn" {
  type        = string
  description = "WAF ACL ARN"
}
variable "ops_bucket_domain_name" {
  type        = string
  description = "Ops bucket Domain Name"
}
variable "ops_bucket_config_folder" {
  type        = string
  description = "Ops bucket config folder path where Ops files are located"
}
variable "cf_s3_origin_default_cache_policy_id" {
  type        = string
  description = "Cloudfront default cache policy ID"
}
variable "lae_maintenance_and_redirects_fn_arn" {
  type        = string
  description = "Edge lambda arn for maintenance and redirects"
}
variable "lae_index_rewrite_fn_arn" {
  type        = string
  description = "Edge lambda arn for Index rewrite"
}
variable "lae_add_security_headers_fn_arn" {
  type        = string
  description = "Edge lambda arn for adding security headers"
}
variable "cf_s3_origin_robots_cache_policy_id" {
  type        = string
  description = "Cloudfront policy ID for robots.txt. Default value will be derived from cf_s3_origin_default_cache_policy_id variable"
  default     = ""
}
variable "cf_s3_origin_favicon_cache_policy_id" {
  type        = string
  description = "Cloudfront policy ID for favicon. Default value will be derived from cf_s3_origin_default_cache_policy_id variable"
  default     = ""
}
variable "logging_bucket_domain_name" {
  type        = string
  description = "Logging bucket domain name"
}
variable "logs_prefix" {
  type        = string
  description = "Log prefix"
}
variable "custom_error_response" {
  type        = list(map(string))
  description = "Custom error response for 404, 503 etc."
}
variable "private_zone_id" {
  type        = string
  description = "Private Zone ID for Route 53 record"
}
variable "additional_origins_map" {
  type        = any
  description = "Additional origins to add to the origins provided by the module"
  default     = null
}
variable "additional_ordered_cache_behaviors" {
  type        = any
  description = "Ordered cache behaviors to add to the behaviors provided by the module"
  default     = []
}

variable "viewer_protocol_policy" {
  type        = string
  description = "protocol policy"
  default     = "redirect-to-https"
}

variable "api_gateways_with_contextpath" {
  type = map(object({
    api_gw_name                          = string
    context_path                         = string
    lae_maintenance_and_redirects_fn_arn = optional(string)
    lae_index_rewrite_fn_arn             = optional(string)
    lae_add_security_headers_fn_arn      = optional(string)

  }))
  description = "list of api gateways to be created and context paths to be mapped to cloudfront"
}

variable "s3_buckets_with_contextpath" {
  type = map(object({
    bucket_name                          = string
    context_path                         = string
    lae_maintenance_and_redirects_fn_arn = optional(string)
    lae_index_rewrite_fn_arn             = optional(string)
    lae_add_security_headers_fn_arn      = optional(string)
  }))
  description = "list of S3 buckets to be created and context paths to be mapped to cloudfront"
}

variable "object_ownership" {
  type        = string
  description = "Object Ownership of the bucket to be created"
  default     = "BucketOwnerPreferred"
}
variable "acl" {
  type        = string
  description = "ACL of the bucket to be created e.g. private, public etc."
  default     = "private"
}
variable "versioning_configuration_status" {
  type        = string
  description = "Versioning configuration for the bucket e.g. Suspended, Enabled etc."
  default     = ""
}
variable "lifecycle_rule_id" {
  type        = string
  description = "Lifecycle rule id for the bucket"
  default     = ""
}
variable "lifecycle_rule_status" {
  type        = string
  description = "Lifecycle rule status for the bucket"
  default     = ""
}
variable "lifecycle_rule_noncurrent_version_expiration_days" {
  type        = number
  description = "Lifecycle rule noncurrent version expiration days for the bucket"
  default     = 30
}
variable "sse_algorithm" {
  type        = string
  description = "SSE Algorithm for the bucket e.g. AES256"
  default     = "AES256"
}
variable "tags" {
  type        = map(string)
  description = "Tags to be added to the resources"
}
variable "website_config_index_suffix" {
  type        = string
  description = "Website index filename in case of hosting a website e.g. index.html"
  default     = ""
}

variable "site_domain_name" {
  type        = string
  description = "CF Site Domain Name"
}

variable "aws_region" {
  type        = string
  description = "AWS region"
  default     = "us-east-1"
}

variable "zone_prefix" {
  type        = string
  description = "zone prefix"
}

variable "root_domain" {
  type        = string
  description = "root domain"
}

variable "create_origin_access_control" {
  description = "Controls if CloudFront origin access control should be created"
  type        = bool
  default     = true
}

variable "origin_access_control" {
  description = "Map of CloudFront origin access control"
  type = map(object({
    name             = string
    description      = string
    origin_type      = string
    signing_behavior = string
    signing_protocol = string
  }))

  default = {
    s3 = {
      name             = "s3-amznws"
      description      = "OAC for Static assets bucket to be used for Cloud Front Origin",
      origin_type      = "s3",
      signing_behavior = "always",
      signing_protocol = "sigv4"
    }
  }
}
