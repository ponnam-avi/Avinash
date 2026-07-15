# vpn

Module to setup and configure Transit Gateway in AWS Organization account for common routing across NRG Shared Network common egress VPN Tunnel

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| aws\_account\_id | ID of the AWS Account passed into the module. | `string` | n/a | yes |
| aws\_account | Name of the AWS account used in tagging resources. | `string` | n/a | yes |
| environment\_name | Name of the environment used in tagging resources | `string` | n/a | yes |
| twg\_resource\_share\_arn | The arn of the Transit Gateway resource share | `string` | n/a | yes |
| tgw\_owner\_id | The owner ID of the Transit Gateway\, in this case the ID of the transit gateway in the Shared Network account | `string` | n/a | yes |
| vpc\_id | The aws\_vpc resource id | `string` | n/a | yes |
| vpc\_default\_route_table\_id | VPC default route table Id created in VPC | `string` | `""` | yes |
| transit\_gateway\_subnets | List of transit gateway subnets IDs | `list(string)` | `""` | yes |


## Outputs

| Name | Description |
|------|-------------|
