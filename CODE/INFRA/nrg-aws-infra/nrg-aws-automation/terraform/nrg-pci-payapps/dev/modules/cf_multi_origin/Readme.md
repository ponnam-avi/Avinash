# Terraform Module: CloudFront with S3, API Gateway, and Lambda@Edge

## Overview

This Terraform module provisions an AWS CloudFront distribution with support for:

- Static website hosting via S3 buckets
- API Gateway integrations
- Lambda@Edge functions for security, redirects, and rewrites
- WAF (Web Application Firewall)
- Logging
- Custom error pages
- Route53 records

The module is designed to be flexible and composable, allowing users to map multiple origins (S3 buckets, APIs) under specific context paths, and optionally apply Lambda@Edge functions to those origins.

---

## Requirements

| Name      | Version   |
|-----------|-----------|
| Terraform | >= 1.3.0  |
| AWS Provider | >= 5.0 |

---

## Providers

| Name | Source |
|------|--------|
| aws  | hashicorp/aws |

---

## Inputs

Below is a list of all input variables supported by the module:

> ℹ️ Required variables must be provided; others have defaults.

| Name | Type | Description | Default |
|------|------|-------------|---------|
| `aliases` | `list(string)` | List of domain names for the CloudFront distribution | n/a |
| `comment` | `string` | Description/comment for the CloudFront distribution | n/a |
| `default_root` | `string` | Filename for the default root document | `"index.html"` |
| `price_class` | `string` | CloudFront price class | `"PriceClass_100"` |
| `waf_acl_arn` | `string` | ARN of the WAF ACL | n/a |
| `ops_bucket_domain_name` | `string` | Domain name of the operations bucket | n/a |
| `ops_bucket_config_folder` | `string` | Path to configuration folder in the ops bucket | n/a |
| `cf_s3_origin_default_cache_policy_id` | `string` | CloudFront cache policy ID for default origin | n/a |
| `cf_s3_origin_robots_cache_policy_id` | `string` | Cache policy ID for robots.txt | `""` |
| `cf_s3_origin_favicon_cache_policy_id` | `string` | Cache policy ID for favicon | `""` |
| `lae_maintenance_and_redirects_fn_arn` | `string` | Lambda@Edge ARN for maintenance/redirects | n/a |
| `lae_index_rewrite_fn_arn` | `string` | Lambda@Edge ARN for index.html rewrite | n/a |
| `lae_add_security_headers_fn_arn` | `string` | Lambda@Edge ARN for security headers | n/a |
| `logging_bucket_domain_name` | `string` | Domain name of the logging bucket | n/a |
| `logs_prefix` | `string` | Prefix for CloudFront logs | n/a |
| `custom_error_response` | `list(map(string))` | Custom error responses (e.g., 404, 503) | n/a |
| `private_zone_id` | `string` | Route 53 private zone ID | n/a |
| `additional_origins_map` | `any` | Additional origins to add to CloudFront | `null` |
| `additional_ordered_cache_behaviors` | `any` | Additional ordered cache behaviors | `[]` |
| `viewer_protocol_policy` | `string` | Viewer protocol policy | `"redirect-to-https"` |
| `api_gateways_with_contextpath` | `map(object)` | API Gateway origin mappings with optional Lambda@Edge functions | n/a |
| `s3_buckets_with_contextpath` | `map(object)` | S3 bucket origin mappings with optional Lambda@Edge functions | n/a |
| `object_ownership` | `string` | Object ownership setting for S3 | `"BucketOwnerPreferred"` |
| `acl` | `string` | S3 bucket ACL | `"private"` |
| `versioning_configuration_status` | `string` | S3 versioning status | `""` |
| `lifecycle_rule_id` | `string` | S3 lifecycle rule ID | `""` |
| `lifecycle_rule_status` | `string` | S3 lifecycle rule status | `""` |
| `lifecycle_rule_noncurrent_version_expiration_days` | `number` | Days to retain non-current versions in S3 | `30` |
| `sse_algorithm` | `string` | Server-side encryption algorithm for S3 | `"AES256"` |
| `tags` | `map(string)` | Tags applied to all resources | n/a |
| `website_config_index_suffix` | `string` | Index document suffix for static websites | `""` |
| `site_domain_name` | `string` | Primary CloudFront domain name | n/a |
| `aws_region` | `string` | AWS region | `"us-east-1"` |
| `zone_prefix` | `string` | Prefix for the DNS zone | n/a |
| `root_domain` | `string` | Root domain name | n/a |
| `create_origin_access_control` | `bool` | Whether to create CloudFront Origin Access Control (OAC) | `true` |
| `origin_access_control` | `map(object)` | Configuration for CloudFront OAC | See below |

#### Default `origin_access_control` Value:
```hcl
{
  s3 = {
    name             = "s3-amznws"
    description      = "OAC for Static assets bucket to be used for Cloud Front Origin"
    origin_type      = "s3"
    signing_behavior = "always"
    signing_protocol = "sigv4"
  }
}
```

## Outputs

output "cloudfront_distribution_id" {
  description = "The ID of the CloudFront distribution"
  value       = aws_cloudfront_distribution.this.id
}

## Usage Exmple

module "cf_module" {
  source = "git::https://github.com/your-org/terraform-aws-cloudfront-module.git"

  aliases         = ["example.com", "www.example.com"]
  comment         = "CloudFront Distribution for static site"
  waf_acl_arn     = "arn:aws:wafv2:us-east-1:123456789012:regional/webacl/ExampleWAF"
  ...
  tags = {
    Environment = "production"
    Project     = "my-web-app"
  }
}
