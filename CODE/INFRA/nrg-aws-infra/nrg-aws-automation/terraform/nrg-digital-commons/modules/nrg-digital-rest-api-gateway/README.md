# nrg-private-bucket

Module to Create REST API Gateway

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| api\_gw\_name | API Gateway Name | `string` | n/a | yes |
| endpoint\_type | Endpoint Type | `string` | REGIONAL | no |
| api\_gw\_tags | API Gateway Tags | `map(string)` | n/a | yes |
| api\_gw\_domain\_name | API Gateway Domain Name | `string` | n/a | yes |
| security\_policy | Security Policy | `string` | TLS_1_2 | no |
| api\_gw\_domain\_tags | Tags for API Gateway Domain | `map(string)` | n/a | yes |
| zone\_id | Private Zone ID from NRG Shared Network Infrastructure | `string` | n/a | yes |
| route53\_record\_type | Route 53 Record Type | `string` | A | no |
| cert\_domain\_name | Certificate Domain Name | `string` | n/a | yes |
| api\_gw\_cert\_tags | Tags for API Gateway Certificate | `map(string)` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| id | API Gateway ID |
| domain\_name | API Gateway Domain Name |
| execution\_arn | Execute ARN |