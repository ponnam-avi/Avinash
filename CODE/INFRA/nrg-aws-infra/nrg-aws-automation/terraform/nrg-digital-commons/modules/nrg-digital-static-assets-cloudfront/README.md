# nrg-private-bucket

Module to create cloudfront for static assets site

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| aliases | List of site domain names for the cloudfront | `list(string)` | n/a | yes |
| comment | Description/Comment for the cloudfront | `string` | n/a | yes |
| default\_root | Filename for the default root | `string` | `index.html` | no |
| price\_class | Price Class for the cloudfront | `string` | `PriceClass_100` | no |
| waf\_acl\_arn | WAF ACL ARN | `string` | n/a | yes |
| app\_bucket\_origin\_access\_control\_id | Application bucket Origin Access Control (OAC) ID | `string` | n/a | yes |
| app\_bucket\_domain\_name | Application bucket Domain Name | `string` | n/a | yes |
| ops\_bucket\_origin\_access\_control\_id | "Ops bucket Origin Access Control (OAC) ID" | `string` | n/a | yes |
| ops\_bucket\_domain\_name | Ops bucket Domain Name | `string` | n/a | yes |
| ops\_bucket\_config\_folder | Ops bucket config folder path where Ops files are located | `string` | n/a | yes |
| cf\_s3\_origin\_default\_cache\_policy\_id | S3 Origin default cache policy id | `string` | n/a | yes |
| lae\_maintenance\_and\_redirects\_fn\_arn | Edge lambda arn for maintenance and redirects | `string` | n/a | yes |
| lae\_index\_rewrite\_fn\_arn | Edge lambda arn for Index rewrite | `string` | n/a | yes |
| lae\_add\_security\_headers\_fn\_arn | Edge lambda arn for adding security headers | `string` | n/a | yes |
| cf\_s3\_origin\_robots\_cache\_policy\_id | Cloudfront policy ID for robots.txt. Default value will be derived from cf_s3_origin_default_cache_policy_id variable | `string` | `""` | no |
| cf\_s3\_origin\_favicon\_cache\_policy\_id | Cloudfront policy ID for favicon. Default value will be derived from cf_s3_origin_default_cache_policy_id variable | `string` | `""` | no |
| logging\_bucket\_domain\_name | Logging bucket domain name | `string` | n/a | yes |
| logs\_prefix | Log prefix | `string` | n/a | yes |
| custom\_error\_response | Custom error response for 404, 503 etc. | `list(map(string))` | n/a | yes |
| cloudfront\_tags | Cloudfront tags | `map(string)` | n/a | yes |
| site\_domain\_name | Site Domain Name | `string` | n/a | yes |
| certificate\_tags | Tags for Cloudfront Certificate | `map(string)` | n/a | yes |
| private\_zone\_id | Private Zone ID for Route 53 record | `string` | n/a | yes |
| additional\_origins\_map | Additional origins map | `any` | null | no |
| additional\_ordered\_cache\_behaviors | Additional ordered cache behaviors | `any` | null | no |

## Outputs

| Name | Description |
|------|-------------|
| cloudfront\_distribution\_id | ID of the Cloudfront created |
| cloudfront\_distribution\_arn | ARN of the Cloudfront created |
| cloudfront\_distribution\_domain\_name | ARN of the Cloudfront created | Domain name of the Cloudfront created |

