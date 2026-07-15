# cross-account-role

Module to create an IAM role for cross-account access

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| role\_name | Name of the role to be created. | `string` | n/a | yes |
| trusted\_arns | ARN of AWS Principals (e.g. IAM users or roles) trusted to assume the role. | `list(string)` | n/a | yes |
| inline\_policies | Inline policies to create on the role. Expects a map with the policy name as the key and the policy document as the value (maximum total policy length: 10,240 characters). | `map(string)` | `{}` | no |
| managed\_policy\_names | List of AWS Managed Policies to attach to the role (max: 10). | `list(string)` | `[]` | no |
| role\_description | Description of the IAM role to be created. | `string` | `""` | no |
| role\_path | Custom path to the role, if desired. | `string` | `"/"` | no |
| role\_tags | Key-value pairs of IAM Role tags, if desired. | `map(string)` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| role\_arn | ARN of the role created |
| role\_name | Name of the role created |

