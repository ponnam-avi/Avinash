# aws-workspace

Creates a Terraform Cloud workspace intended for use with AWS. 

## Functionality

### Workspace Variables

Credentials are configured using the AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY environment variables. Additionally, an environment variable TF_VAR_aws_account_id is created
on the workspace. This allows the workspace to optionally read the AWS account ID by creating a variable named "aws_account_id"
in it's configuration and referencing it in the code. If the workspace does not use that variable, it is silently ignored.

### GitHub VCS Integration

All workspaces require a VCS repo and working directory. This allows change control via GitHub pull requests.

### Auto-apply

Terraform Cloud allows workspaces to apply runs automatically. This functionality is disabled by default for stability reasons
but can optionally be enabled via the input `auto_apply`

### Working directory and `additional_trigger_directories`

By default, Terraform Cloud will trigger runs when changes are detected in the working directory within the source control
repository. Optionally, you can add additional paths within the repository for Terraform Cloud to watch. Typically this is
used to trigger changes when modules have changed and the path to the module lives outside the working directory.

For example, if your working directory is /my/workspace, and you reference a module /my/module, you should set `additional_trigger_directories`
to `["my/module"]` to tell Terraform Cloud to trigger a run if there is a change in that module.

### Workspace Permissions

By default, only users with organization-level permissions to access workspaces (owners, etc.) will be able to access the
created workspace. To give access to other teams, you will need to set the appropriate input for the desired level of access.

## Providers

| Name | Version |
|------|---------|
| tfe | >= 0.15.1 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| additional\_trigger\_directories | Additional directories which Terraform Cloud will watch for changes and trigger runs if changes are detected (don't include leading '/') | `list(string)` | `[]` | no |
| admin\_team\_ids | Team IDs of the Terraform Cloud teams that should have 'admin' access to the workspace | `list(string)` | `[]` | no |
| auto\_apply | Whether to auto-apply the workspace after successful plan operations | `bool` | `false` | no |
| aws\_account\_id | AWS Account ID used to set the 'TF\_VAR\_aws\_account\_id' environment variable | `string` | n/a | yes |
| aws\_credentials | AWS Credentials | <pre>object({<br>    access_key_id     = string<br>    secret_access_key = string<br>  })</pre> | n/a | yes |
<!-- | global\_remote\_state | Whether the workspace allows all workspaces in the organization to access its state data during runs | `bool` | `true` | no | -->
| organization | n/a | `string` | `"nrg-digital"` | no |
| plan\_team\_ids | Team IDs of the Terraform Cloud teams that should have 'plan' access to the workspace | `list(string)` | `[]` | no |
| read\_team\_ids | Team IDs of the Terraform Cloud teams that should have 'read' access to the workspace | `list(string)` | `[]` | no |
| source\_control | Source control configuration. 'repo' should be in the format <ORG>/<NAME> (e.g. digital-it-apps/Digital-IT-Projects/my-repo). 'working\_directory' should not include the leading '/' | <pre>object({<br>    repo              = string<br>    branch            = string<br>    oauth_token_id    = string<br>    working_directory = string<br>  })</pre> | n/a | yes |
| terraform\_version | Terraform version | `string` | n/a | yes |
| workspace\_name | Name of the workspace | `string` | n/a | yes |
| write\_team\_ids | Team IDs of the Terraform Cloud teams that should have 'write' access to the workspace | `list(string)` | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| workspace\_id | The workspace external ID (e.g. ws-123abc) |

