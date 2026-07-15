# nrg-private-bucket

Module to Create NRG brand spaecic OE and OAM resources e.g. GME Signup, Shop, My account resources like Buckets, Ops Config, API Gateways, Cloudfronts

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| company\_name | Company name | `string` | n/a | yes |
| brand\_name | Brand name | `string` | n/a | yes |
| zone\_prefix | Zone Prefix (Account name on AWS Console with -) | `string` | n/a | yes |
| aws\_account\_id | Account ID on AWS Console | `string` | n/a | yes |
| environment | Project environment e.g. dev, stage, prelive, prod etc. | `string` | n/a | yes |
| ccoe\_naming\_standards | CCoE naming standards | `map(string)` | n/a | yes |
| common\_tags | Common tags for all the resources | `map(string)` | n/a | yes |
| common\_name\_prefix | Common name prefix for resource naming | `string` | n/a | yes |
| root\_domain | Root domain in AWS | `string` | nrgdigitalawscloud.com | no |
| aws\_region | AWS Region where resources will be created | `string` | n/a | yes |
| cross\_acct\_role\_policy\_type | Policy type to be used in cross account role module | `string` | Service | no |
| app\_display\_name | Application display name to be used in comment/description e.g. Reliant, GME etc. | `string` | n/a | yes |
| private\_zone\_id | Private Zone ID from Shared Network Infrastructure workspace | `string` | n/a | yes |
| create\_sam_artifacts\_bucket | Determines whether to create SAM Artifacts bucket. If any of the sam bucket folders is to be created, this flag will be overridden and bucket will be created | `bool` | true | no |
| sam\_bucket\_folder\_paths | Set of folder paths to be created under SAM Artifacts bucket | `set(string)` | [] | no |
| create\_logs\_bucket | Determines whether to create logs bucket. If any of the cloudfront is to be created, this flag will be overridden and bucket will be created | `bool` | true | no |
| create\_oe\_artifacts\_bucket | Determines whether to create OE Artifacts bucket | `bool` | true | no |
| create\_api\_gateways | Will create set of API Gateways | `set(string)` | [] | no |
| create\_sns\_topics | Will create set of SNS Topics | `set(string)` | [] | no 
| create\_sqs\_queues | Will create set of SQS Queues | `set(string)` | [] | no
| create\_static\_assets\_cloudfronts | Will create set of Cloudfronts | `list(object)` | [] | no |
| create\_gateway\_vpc\_endpoints | Will create set of Gateway Endpoints e.g. s3, dynamodb | `object` | null | no |
| create\_interface\_vpc\_endpoints | Will create set of Interface Endpoints | `object` | null | no |
| resources\_for\_parameter\_store\_access\_policy | List of resources for Parameter Store Access Policy doc | `set(string)` | n/a | yes |
| resources\_for\_secrets\_manager\_access\_policy | List of resources for Secrets Manager Access Policy doc | `set(string)` | n/a | yes |
| app\_lambda\_deploy\_role\_inline\_policies\_additional | List of additional inline policies to be added to Lambda Deploy Role | `map(string)` | {} | no |
| app\_lambda\_execution\_role\_inline\_policies\_additional | List of additional inline policies to be added to Lambda Execution Role | `map(string)` | {} | no |


## Outputs

| Name | Description |
|------|-------------|
| s3\_sam\_bucket\_id | The name of the s3 bucket to store serverless artifacts for the AWS account |
| s3\_ops\_bucket\_id | The name of the s3 bucket for digital ops |
| s3\_logs\_bucket\_id | The name of the s3 bucket for logs |
| s3\_static\_assets\_ids | The names of the s3 bucket for static assets |
| app\_lambda\_execution\_role\_arn | The arn of the Lambda Runtime role used by the application |
| app\_lambda\_deploy\_role\_arn | The arn of the Lambda Deploy role used by the application for deploying resources as part of the ADO pipeline |
| api\_gateway\_ids | API Gateway IDs |
| api\_gateway\_domain\_names | API Gateway Names |
| api\_gateway\_waf\_acl\_arn | API Gateway WAF ACL Arn |
| app\_security\_group\_id | App Security Group ID |
| cloudfront\_distribution\_domain\_names | Cloudfront distribution domain names |
| app\_cloudwatch\_log\_group\_arn | App Cloudwatch log group Arn |
| app\_cloudfront\_waf\_acl\_arn | Cloudfront WAF ARL Arn |