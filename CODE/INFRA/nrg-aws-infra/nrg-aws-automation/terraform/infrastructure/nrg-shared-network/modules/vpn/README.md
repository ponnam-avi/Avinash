# vpn

Module to create VPN Gateway, Customer Gateway and necessary route associations for the VPN tunnel

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| aws\_account | Name of the AWS account used in tagging resources. | `string` | n/a | yes |
| tag\_environment\_name | Name of the environment used in taggig resources | `string` | n/a | yes |
| vpc\_id | The aws\_vpc resource id | `string` | n/a | yes |
| customer\_gateway\_external\_ip | The IP Address of the customer gateway | `string` | n/a | yes |
| office\_network\_cidrs | List of CIDR blocks used to create static routes for VPN | `list(string)` | `""` | yes |
| route\_table\_ids | List of route table IDs to propagate routes to VPN Gateway. | `list(string)` | `""` | yes |

## Outputs

| Name | Description |
|------|-------------|
| vpn\_customer\_gateway\_configuration | XML Configuration for VPN Connection to Customer Gateway |
| vpn\_tunnel1\_ip\_address | External IP Address of the VPN tunnel 1 |
| vpn\_tunnel1\_preshared\_key | Preshare key for VPN tunnel 1 |
| vpn\_tunnel2\_ip\_address | External IP Address of the VPN tunnel 2 |
| vpn\_tunnel2\_preshared\_key | Preshare key for VPN tunnel 2 |
