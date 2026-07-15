#  Main
resource "tfe_workspace" "nrg_workspaces" {
  for_each   = local.aggregated_workspace_list

  name                          = each.value.workspace_name
  organization                  = each.value.organization
  terraform_version             = each.value.terraform_version
  auto_apply                    = each.value.auto_apply
  allow_destroy_plan            = each.value.allow_destroy_plan
  execution_mode                = each.value.execution_mode
  agent_pool_id                 = each.value.execution_mode == "agent" ? each.value.agent_pool_id : null
  global_remote_state           = each.value.global_remote_state
  speculative_enabled           = each.value.speculative_enabled
  structured_run_output_enabled = each.value.structured_run_output_enabled
  queue_all_runs                = false # Workspaces must have a run initiated manually before VCS integration will trigger runs
  working_directory             = each.value.source_control.working_directory
  file_triggers_enabled         = true
  trigger_prefixes              = each.value.additional_trigger_directories
  tag_names                     = each.value.terraform_tags
  vcs_repo {
    identifier     = each.value.source_control.repo
    oauth_token_id = each.value.source_control.oauth_token_id
    branch         = each.value.source_control.branch
  }
}

resource "tfe_variable" "aws_access_key_id" {
  for_each   = local.aggregated_workspace_list

  key          = "AWS_ACCESS_KEY_ID"
  value        = each.value.aws_credentials == null ? "" : each.value.aws_credentials.access_key_id
  category     = "env"
  sensitive    = false
  workspace_id =  tfe_workspace.nrg_workspaces[each.value.workspace_name].id 
  description  = "AWS Account Access Key ID"
}

resource "tfe_variable" "aws_secret_access_key" {
  for_each   = local.aggregated_workspace_list

  key          = "AWS_SECRET_ACCESS_KEY"
  value        = each.value.aws_credentials == null ? "" : each.value.aws_credentials.secret_access_key
  category     = "env"
  sensitive    = true
  workspace_id = tfe_workspace.nrg_workspaces[each.value.workspace_name].id
  description  = "AWS Account Secret Access Key"
}

resource "tfe_variable" "aws_account_id" {
  for_each   = local.aggregated_workspace_list

  key          = "TF_VAR_aws_account_id"
  value        = each.value.aws_account_id
  category     = "env"
  sensitive    = false
  workspace_id = tfe_workspace.nrg_workspaces[each.value.workspace_name].id
  description  = "Primary AWS account ID (can be optionally used by the workspace)"
}

resource "tfe_team_access" "admin" {
  for_each   = local.workspaceadminteams-map

  access       = "admin"
  team_id      = each.value.teamid
  workspace_id = tfe_workspace.nrg_workspaces[each.value.workspace_name].id
}

resource "tfe_team_access" "write" {
  for_each     = local.workspacewriteteams-map

  access       = "write"
  team_id      = each.value.teamid
  workspace_id = tfe_workspace.nrg_workspaces[each.value.workspace_name].id
}

resource "tfe_team_access" "plan" {
  for_each     = local.workspaceplanteams-map
  access       = "plan"
  team_id      = each.value.teamid
  workspace_id = tfe_workspace.nrg_workspaces[each.value.workspace_name].id
}

resource "tfe_team_access" "read" {
  for_each     = local.workspacereadteams-map
  access       = "read"
  team_id      = each.value.teamid
  workspace_id = tfe_workspace.nrg_workspaces[each.value.workspace_name].id
}
