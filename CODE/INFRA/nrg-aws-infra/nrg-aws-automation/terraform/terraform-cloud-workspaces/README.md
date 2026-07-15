# terraform-cloud-workspaces

Terraform configuration used to manage Terraform Cloud workspaces. This is intended to be run within Terraform Cloud
and automate the creation and configuration of other Terraform Cloud workspaces. It uses the TFE Terraform provider to do
so. The workspace using this code must have the environment variable TFE_TOKEN set to a valid Terraform Cloud token
with permissions to create workspaces within the organization.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| aws\_access\_key\_id | AWS Access Key ID for Terraform Cloud Service User | `string` | n/a | yes |
| aws\_secret\_access\_key | AWS Access Key Secret for Terraform Cloud Service User | `string` | n/a | yes |
| github\_vcs\_token\_id | GitHub integration VCS Token ID | `string` | n/a | yes |

## Outputs

No output.

