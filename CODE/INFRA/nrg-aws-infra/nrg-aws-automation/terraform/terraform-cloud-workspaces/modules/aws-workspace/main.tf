resource "tfe_workspace" "this" {
  name                          = var.workspace_name
  organization                  = var.organization
  terraform_version             = var.terraform_version
  auto_apply                    = var.auto_apply
  allow_destroy_plan            = var.allow_destroy_plan
  execution_mode                = var.execution_mode
  agent_pool_id                 = var.execution_mode == "agent" ? var.agent_pool_id : null
  global_remote_state           = var.global_remote_state
  speculative_enabled           = var.speculative_enabled
  structured_run_output_enabled = var.structured_run_output_enabled
  queue_all_runs                = false # Workspaces must have a run initiated manually before VCS integration will trigger runs
  working_directory             = var.source_control.working_directory
  file_triggers_enabled         = true
  trigger_prefixes              = var.additional_trigger_directories
  tag_names                     = var.terraform_tags
  vcs_repo {
    identifier     = var.source_control.repo
    oauth_token_id = var.source_control.oauth_token_id
    branch         = var.source_control.branch
  }
}

resource "tfe_variable" "aws_access_key_id" {
  key          = "AWS_ACCESS_KEY_ID"
  value        = var.aws_credentials.access_key_id
  category     = "env"
  sensitive    = false
  workspace_id = tfe_workspace.this.id
  description  = "AWS Account Access Key ID"
}

resource "tfe_variable" "aws_secret_access_key" {
  key          = "AWS_SECRET_ACCESS_KEY"
  value        = var.aws_credentials.secret_access_key
  category     = "env"
  sensitive    = true
  workspace_id = tfe_workspace.this.id
  description  = "AWS Account Secret Access Key"
}

resource "tfe_variable" "aws_account_id" {
  key          = "TF_VAR_aws_account_id"
  value        = var.aws_account_id
  category     = "env"
  sensitive    = false
  workspace_id = tfe_workspace.this.id
  description  = "Primary AWS account ID (can be optionally used by the workspace)"
}

resource "tfe_team_access" "admin" {
  for_each     = toset(var.admin_team_ids)
  access       = "admin"
  team_id      = each.key
  workspace_id = tfe_workspace.this.id
}

resource "tfe_team_access" "write" {
  for_each     = toset(var.write_team_ids)
  access       = "write"
  team_id      = each.key
  workspace_id = tfe_workspace.this.id
}

resource "tfe_team_access" "plan" {
  for_each     = toset(var.plan_team_ids)
  access       = "plan"
  team_id      = each.key
  workspace_id = tfe_workspace.this.id
}

resource "tfe_team_access" "read" {
  for_each     = toset(var.read_team_ids)
  access       = "read"
  team_id      = each.key
  workspace_id = tfe_workspace.this.id
}
