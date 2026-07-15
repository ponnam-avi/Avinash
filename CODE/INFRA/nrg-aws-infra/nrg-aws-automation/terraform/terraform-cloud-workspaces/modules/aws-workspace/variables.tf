variable "workspace_name" {
  type        = string
  description = "Name of the workspace"
}

variable "organization" {
  type    = string
  default = "nrg-digital"
}

variable "terraform_version" {
  type        = string
  description = "Terraform version"
}

variable "terraform_tags" {
  type        = list(string)
  description = "list of tags to apply for on each workspaces"
  default     = []
}

variable "source_control" {
  type = object({
    repo              = string
    branch            = string
    oauth_token_id    = string
    working_directory = string
  })
  description = "Source control configuration. 'repo' should be in the format <ORG>/<NAME> (e.g. digital-it-apps/Digital-IT-Projects/my-repo). 'working_directory' should not include the leading '/'"
}

variable "additional_trigger_directories" {
  type        = list(string)
  description = "Additional directories which Terraform Cloud will watch for changes and trigger runs if changes are detected (don't include leading '/')"
  default     = []
}

variable "allow_destroy_plan" {
  type        = bool
  description = "Whether destroy plans can be queued on the workspace"
  default     = true
}

variable "auto_apply" {
  type        = bool
  description = "Whether to auto-apply the workspace after successful plan operations"
  default     = false
}

variable "admin_team_ids" {
  type        = list(string)
  description = "Team IDs of the Terraform Cloud teams that should have 'admin' access to the workspace"
  default     = []
}

variable "execution_mode" {
  type        = string
  description = "Which execution mode to use. Using Terraform Cloud, valid values are remote, local or agent"
  default     = "remote"
}

variable "agent_pool_id" {
  type        = string
  description = "Which pool id to use if execution mode is agent pool."
  default     = "apool-fQjdsM2PaS52DRf9"
}

variable "global_remote_state" {
  type        = bool
  description = "Whether the workspace allows all workspaces in the organization to access its state data during runs"
  default     = true
}

variable "write_team_ids" {
  type        = list(string)
  description = "Team IDs of the Terraform Cloud teams that should have 'write' access to the workspace"
  default     = []
}

variable "plan_team_ids" {
  type        = list(string)
  description = "Team IDs of the Terraform Cloud teams that should have 'plan' access to the workspace"
  default     = []
}

variable "read_team_ids" {
  type        = list(string)
  description = "Team IDs of the Terraform Cloud teams that should have 'read' access to the workspace"
  default     = []
}

variable "speculative_enabled" {
  type        = bool
  description = "Whether this workspace allows speculative plans"
  default     = true
}

variable "structured_run_output_enabled" {
  type        = bool
  description = "Whether this workspace should show output from Terraform runs using the enhanced UI when available"
  default     = true
}

variable "aws_account_id" {
  type        = string
  description = "AWS Account ID used to set the 'TF_VAR_aws_account_id' environment variable"
}

variable "aws_credentials" {
  type = object({
    access_key_id     = string
    secret_access_key = string
  })

  description = "AWS Credentials"
}
