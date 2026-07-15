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
    type = string
    description = "Price Class for the cloudfront"
    default = "PriceClass_100"
}
variable "waf_acl_arn" {
    type = string
    description = "WAF ACL ARN"
}
variable "app_bucket_origin_access_control_id" {
    type = string
    description = "Application bucket Origin Access Control (OAC) ID"
}
variable "app_bucket_domain_name" {
    type = string
    description = "Application bucket Domain Name"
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
variable "cf_s3_origin_default_cache_policy_id" {
    type = string
    description = "Cloudfront default cache policy ID"
}
variable "lae_maintenance_and_redirects_fn_arn" {
    type = string
    description = "Edge lambda arn for maintenance and redirects"
}
variable "lae_index_rewrite_fn_arn" {
    type = string
    description = "Edge lambda arn for Index rewrite"
}
variable "lae_add_security_headers_fn_arn" {
    type = string
    description = "Edge lambda arn for adding security headers"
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
variable "site_domain_name" {
    type = string
    description = "Site Domain Name"
}
variable "certificate_tags" {
    type = map(string)
    description = "Tags for Cloudfront Certificate"
}
variable "private_zone_id" {
    type = string
    description = "Private Zone ID for Route 53 record"
}
variable "additional_origins_map" {
    type = any
    description = "Additional origins to add to the origins provided by the module"
    default = null
}
variable "additional_ordered_cache_behaviors" {
    type = any
    description = "Ordered cache behaviors to add to the behaviors provided by the module"
    default = []
}

variable "viewer_protocol_policy" {
  type = string
  description = "protocol policy"
  default = "redirect-to-https"
}

variable "external_acm_cert_arn" {
    type = string
    description = "External ACM Certificate ARN"
    default = ""
}