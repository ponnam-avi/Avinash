# nrg-private-bucket

Module to create Lambda Edge function at Cloudfront for Operations Bucket

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| template\_filename | Source filename for the tempalte in nrg-digital-commons/lambdas/source folder | `string` | n/a | yes |
| template\_file\_map | Parameter value map for the template file | `map(string)` | n/a | yes |
| function\_name | Name of the Lambda function | `string` | n/a | yes |
| lae\_execution\_role\_arn | Execution role arn for the Lambda @Edge function | `string` | n/a | yes |
| function\_handler\_name | Funciton handler name | `string` | n/a | yes |
| function\_runtime | Function runtime environment e.g. nodejs16.x | `string` | nodejs16.x | no |
| function\_tags | Lambda function tags | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| qualified\_arn | Lambda At Edge function's qualified arn |