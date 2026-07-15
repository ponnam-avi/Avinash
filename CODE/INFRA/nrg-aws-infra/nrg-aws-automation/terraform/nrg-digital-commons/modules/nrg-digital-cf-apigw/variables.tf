variable "aliases" {
    type = list(string)
    description = "List of site domain names for the cloudfront"
}
variable "comment" {
    type = string
    description = "Description/Comment for the cloudfront"
}
variable "default_root" {
    type = string
    description = "Filename for the default root"
    default = "index.html"
}

variable "price_class" {
  description = "CloudFront distribution price class"
  type        = string
  default     = "PriceClass_100"
  validation {
    condition = contains([
      "PriceClass_All",
      "PriceClass_200",
      "PriceClass_100"
    ], var.cloudfront_price_class)
    error_message = "Price class must be PriceClass_All, PriceClass_200, or PriceClass_100."
  }
}

variable "waf_acl_arn" {
    type = string
    description = "WAF ACL ARN"
}


variable "ops_bucket_origin_access_control_id" {
    type = string
    description = "Ops bucket Origin Access Control (OAC) ID"
}
variable "ops_bucket_domain_name" {
    type = string
    description = "Ops bucket Domain Name"
}
variable "ops_bucket_config_folder" {
    type = string
    description = "Ops bucket config folder path where Ops files are located"
}

variable "cf_s3_origin_robots_cache_policy_id" {
    type = string
    description = "Cloudfront policy ID for robots.txt. Default value will be derived from cf_s3_origin_default_cache_policy_id variable"
    default = ""
}

variable "cf_s3_origin_favicon_cache_policy_id" {
    type = string
    description = "Cloudfront policy ID for favicon. Default value will be derived from cf_s3_origin_default_cache_policy_id variable"
    default = ""
}
variable "cf_s3_origin_default_cache_policy_id" {
    type = string
    description = "Cloudfront default cache policy ID"
}
variable "public_rest_api_gateways" {
  description = "List of API Gateway names to create"
  type        = list(string)
  validation {
    condition     = length(var.public_rest_api_gateways) > 0
    error_message = "At least one API Gateway name must be provided."
  }
}

variable "ops_s3_bucket" {
  description = "Name of the S3 bucket for CloudFront origin"
  type        = string
}

variable "viewer_protocol_policy" {
  type = string
  description = "protocol policy"
  default = "redirect-to-https"
}

variable "cf_s3_origin_default_cache_policy_id" {
    type = string
    description = "Cloudfront default cache policy ID"
}

variable "site_domain_name" {
    type = string
    description = "Site Domain Name"
}
variable "certificate_tags" {
    type = map(string)
    description = "Tags for Cloudfront Certificate"
}
variable "logging_bucket_domain_name" {
    type = string
    description = "Logging bucket domain name"
}
variable "logs_prefix" {
    type = string
    description = "Log prefix"
}
variable "custom_error_response" {
    type = list(map(string))
    description = "Custom error response for 404, 503 etc."
}
variable "cloudfront_tags" {
    type = map(string)
    description = "Cloudfront tags"
}