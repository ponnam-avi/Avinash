# Locals
locals {
  workspaceadminteams-list = flatten([
    for workspace in local.aggregated_workspace_list: [
      for teamid in workspace.admin_team_ids: {
        workspace_name = "${workspace.workspace_name}"
        teamid = "${teamid}"
      }
    ]
  ])

  workspaceadminteams-map = {
    for obj in local.workspaceadminteams-list : "${obj.workspace_name}-${obj.teamid}" => obj
  }

    workspacewriteteams-list = flatten([
    for workspace in local.aggregated_workspace_list: [
      for teamid in workspace.write_team_ids: {
        workspace_name = "${workspace.workspace_name}"
        teamid = "${teamid}"
      }
    ]
  ])

  workspacewriteteams-map = {
    for obj in local.workspacewriteteams-list : "${obj.workspace_name}-${obj.teamid}" => obj
  }

  workspacereadteams-list = flatten([
    for workspace in local.aggregated_workspace_list: [
      for teamid in workspace.read_team_ids: {
        workspace_name = "${workspace.workspace_name}"
        teamid = "${teamid}"
      }
    ]
  ])

  workspacereadteams-map = {
    for obj in local.workspacereadteams-list : "${obj.workspace_name}-${obj.teamid}" => obj
  }

  workspaceplanteams-list = flatten([
    for workspace in local.aggregated_workspace_list: [
      for teamid in workspace.plan_team_ids: {
        workspace_name = "${workspace.workspace_name}"
        teamid = "${teamid}"
      }
    ]
  ])

  workspaceplanteams-map = {
    for obj in local.workspaceplanteams-list : "${obj.workspace_name}-${obj.teamid}" => obj
  }
  
  workspace_names   =   {for workspace in tfe_workspace.nrg_workspaces: workspace.id => workspace.name}
  
  non_environment_list  = {for workspace in var.workspace_list : workspace.workspace_name => workspace if workspace.include_environments == false}
  dev_environment_list  = {for workspace in var.workspace_list : "${workspace.workspace_name}-dev" => workspace if workspace.include_environments == true && workspace.environments.dev == true}
  stage_environment_list  = {for workspace in var.workspace_list : "${workspace.workspace_name}-stage" => workspace if workspace.include_environments == true && workspace.environments.stage == true}
  prelive_environment_list  = {for workspace in var.workspace_list : "${workspace.workspace_name}-prelive" => workspace if workspace.include_environments == true && workspace.environments.prelive == true}
  prod_environment_list  = {for workspace in var.workspace_list : "${workspace.workspace_name}-prod" => workspace if workspace.include_environments == true && workspace.environments.prod == true}
  sandbox_environment_list  = {for workspace in var.workspace_list : "${workspace.workspace_name}-sandbox" => workspace if workspace.include_environments == true && workspace.environments.sandbox == true}

   combined_workspace_list = merge(local.non_environment_list, local.dev_environment_list, local.stage_environment_list, local.prelive_environment_list, local.prod_environment_list, local.sandbox_environment_list )

    app_workspaces = {
        for name,workspace in local.combined_workspace_list : name =>  
        {
                workspace_name                  = name
                organization                    = workspace.organization
                terraform_version               = workspace.terraform_version
                terraform_tags                  = workspace.include_environments == true ? concat(workspace.terraform_tags,["env:${split("-", name)[length(split("-", name))-1]}"]) : workspace.terraform_tags
                source_control                  = {
                                                    repo                        = workspace.source_control.repo
                                                    branch                      = workspace.source_control.branch
                                                    oauth_token_id                 = workspace.source_control.oauth_token_id
                                                    working_directory           =  workspace.include_environments == true ? "${workspace.source_control.working_directory}/${workspace.workspace_name}/${split("-", name)[length(split("-", name))-1]}" : workspace.source_control.working_directory
                                                    infra_working_directory     = workspace.include_environments == true ? "${workspace.source_control.infra_working_directory}/${workspace.workspace_name}-${split("-", name)[length(split("-", name))-1]}" : workspace.source_control.infra_working_directory
                                                }
                additional_trigger_directories  = workspace.additional_trigger_directories
                allow_destroy_plan              = workspace.allow_destroy_plan
                auto_apply                      = workspace.auto_apply
                admin_team_ids                  = workspace.admin_team_ids
                write_team_ids                  = workspace.write_team_ids
                read_team_ids                   = workspace.read_team_ids
                plan_team_ids                   = workspace.plan_team_ids
                infra_admin_team_ids            = workspace.infra_admin_team_ids
                infra_write_team_ids            = workspace.infra_write_team_ids
                infra_read_team_ids             = workspace.infra_read_team_ids
                infra_plan_team_ids             = workspace.infra_plan_team_ids           
                execution_mode                  = workspace.execution_mode
                agent_pool_id                   = workspace.agent_pool_id
                global_remote_state             = workspace.global_remote_state
                speculative_enabled             = workspace.speculative_enabled
                structured_run_output_enabled   = workspace.structured_run_output_enabled
                aws_account_id                  = workspace.include_environments == true ? lookup(workspace.aws_account_id_list, "${split("-", name)[length(split("-", name))-1]}", workspace.aws_account_id)  : workspace.aws_account_id
                aws_credentials                 = workspace.include_environments == true ? lookup(workspace.aws_credential_list, "${split("-", name)[length(split("-", name))-1]}", workspace.aws_credentials) : workspace.aws_credentials
                create_infra_workspaces         = workspace.create_infra_workspaces
                terraform_infrastructure_tags   = workspace.include_environments == true ? concat(workspace.terraform_infrastructure_tags,["env:${split("-", name)[length(split("-", name))-1]}"]) : workspace.terraform_infrastructure_tags
                include_environments            = workspace.include_environments
                environments                    = workspace.environments
                aws_account_id_list             = workspace.aws_account_id_list
                aws_credential_list             = workspace.aws_credential_list
     } 
}

  infrastructure_workspaces = {
        for workspace in local.app_workspaces : "infrastructure-${workspace.workspace_name}" =>  
        {
        workspace_name                  = "infrastructure-${workspace.workspace_name}"
        organization                    = workspace.organization
        terraform_version               = workspace.terraform_version
        terraform_tags                  = concat(workspace.terraform_infrastructure_tags, ["svc:infra"])
        source_control                  = {
                                                    repo                        = workspace.source_control.repo
                                                    branch                      = workspace.source_control.branch
                                                    oauth_token_id                 = workspace.source_control.oauth_token_id
                                                    working_directory           = workspace.source_control.infra_working_directory
                                                    infra_working_directory     = workspace.source_control.infra_working_directory
                                           }
        additional_trigger_directories  = workspace.additional_trigger_directories
        allow_destroy_plan              = workspace.allow_destroy_plan
        auto_apply                      = workspace.auto_apply
        admin_team_ids                  = workspace.infra_admin_team_ids
        write_team_ids                  = workspace.infra_write_team_ids
        read_team_ids                   = workspace.infra_read_team_ids
        plan_team_ids                   = workspace.infra_plan_team_ids
        infra_admin_team_ids            = workspace.infra_admin_team_ids
        infra_write_team_ids            = workspace.infra_write_team_ids
        infra_read_team_ids             = workspace.infra_read_team_ids
        infra_plan_team_ids             = workspace.infra_plan_team_ids           
        execution_mode                  = workspace.execution_mode
        agent_pool_id                   = workspace.agent_pool_id
        global_remote_state             = workspace.global_remote_state
        speculative_enabled             = workspace.speculative_enabled
        structured_run_output_enabled   = workspace.structured_run_output_enabled
        aws_account_id                  = workspace.aws_account_id
        aws_credentials                 = workspace.aws_credentials
        create_infra_workspaces         = workspace.create_infra_workspaces
        terraform_infrastructure_tags   = workspace.terraform_infrastructure_tags
        include_environments            = workspace.include_environments
        environments                    = workspace.environments
        aws_account_id_list             = workspace.aws_account_id_list
        aws_credential_list             = workspace.aws_credential_list
     } if workspace.create_infra_workspaces == true
}

  aggregated_workspace_list = merge(local.app_workspaces, local.infrastructure_workspaces)
}