# nrg-private-bucket

Module to create private bucket for NRG applications

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| bucket\_id | ID of the bucket to be created. | `string` | n/a | yes |
| object\_ownership | Object Ownership of the bucket to be created | `string` | BucketOwnerPreferred | no |
| acl | ACL of the bucket to be created e.g. private, public etc. | `string` | private | no |
| block\_public\_acls | aws s3 bucket block public acl flag | `bool` | true | no
| block\_public\_policy | aws s3 bucket block public policy flag | `bool` | true | no
| ignore\_public\_acls | aws s3 bucket ignore public acl flag | `bool` | true | no
| restrict\_public\_buckets | aws s3 bucket restrict public buckets  flag | `bool` | true | no
| versioning\_configuration\_status | Versioning configuration for the bucket e.g. Suspended, Enabled etc. | `string` | `""` | no |
| lifecycle\_rule\_id | Lifecycle rule id for the bucket | `string` | `""` | no |
| lifecycle\_rule\_status | Lifecycle rule status for the bucket | `string` | `""` | no |
| lifecycle\_rule\_filter\_prefix | Lifecycle rule filter prefix for the bucket | `string` | `/` | no |
| lifecycle\_rule\_glacier\_transition\_days | Lifecycle rule - Number of days to transition object of the bucket to Glacier | `number` | `180` | no |
| lifecycle\_rule\_noncurrent\_version\_expiration_days | Lifecycle rule noncurrent version expiration days for the bucket | `number` | `30` | no |
| sse\_algorithm | SSE Algorithm for the bucket e.g. AES256 | `string` | AES256 | no |
| tags | Bucket tags list | `map(string)` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| bucket\_id | Bucket ID |
| bucket\_domain\_name | Bucket Domain Name |
| bucket\_regional\_domain\_name | Bucket Regional Domain Name |
| arn | Bucket ARN |

