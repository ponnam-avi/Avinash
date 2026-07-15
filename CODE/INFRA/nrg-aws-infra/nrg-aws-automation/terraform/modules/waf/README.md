# waf

Module to create an WAF v2 resource to restri

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| common\_name\_prefix | Prefix to use when naming resources. | `string` | n/a | yes|
| common\_tags | Map of common tags to apply to resources | `map(map(any))` | n/a | yes |
| scope | Specifies whether this is for an AWS CloudFront distribution or for a REGIONAL application | `string` | n/a | yes |
| ip\_address\_version | Specify IPV4 or IPV6 | `string` | IPV4 | yes |
| ip\_addresses | Contains an list of strings that specify one or more IP addresses or blocks of IP addresses in Classless | `list(string)` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| waf\_acl\_id | The ID of the WAF WebACL |
| waf\_acl\_arn | The arn of the WAF WebACL |
