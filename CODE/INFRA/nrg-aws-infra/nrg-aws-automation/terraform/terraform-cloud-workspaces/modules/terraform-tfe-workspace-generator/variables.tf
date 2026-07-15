variable "workspace_list" {
  # description = "Map of the workspaces to be created"
  description = <<EOT
    workspace_list ("Map of the workspaces to be created") = {
      workspace_name : "Name of the workspace"
      organization : "Name of the terraform organization"
      terraform_version : "Terraform version"
      terraform_tags : "list of tags to apply for on each workspaces"
      source_control : "Source control configuration. 'repo' should be in the format <ORG>/<NAME> (e.g. digital-it-apps/Digital-IT-Projects/my-repo). 'working_directory' should not include the leading '/'"
      additional_trigger_directories : "Additional directories which Terraform Cloud will watch for changes and trigger runs if changes are detected (don't include leading '/')"
      allow_destroy_plan : "Whether destroy plans can be queued on the workspace"
      auto_apply : "Whether to auto-apply the workspace after successful plan operations"
      admin_team_ids : "Team IDs of the Terraform Cloud teams that should have 'admin' access to the workspace"
      write_team_ids : "Team IDs of the Terraform Cloud teams that should have 'write' access to the workspace"
      plan_team_ids : "Team IDs of the Terraform Cloud teams that should have 'plan' access to the workspace"
      read_team_ids : "Team IDs of the Terraform Cloud teams that should have 'read' access to the workspace"
      execution_mode : "Which execution mode to use. Using Terraform Cloud, valid values are remote, local or agent"
      agent_pool_id : "Which pool id to use if execution mode is agent pool."
      global_remote_state : "Whether the workspace allows all workspaces in the organization to access its state data during runs"
      speculative_enabled : "Whether this workspace allows speculative plans"
      structured_run_output_enabled : "Whether this workspace should show output from Terraform runs using the enhanced UI when available"
      aws_account_id : "AWS Account ID used to set the 'TF_VAR_aws_account_id' environment variable"
      aws_credentials : "Terraform service account credentials"
      create_infra_workspaces : "Should infrastructure workspaces be created as well"
    }
  EOT  
  type = map(object({
    workspace_name                 = string
    organization                   = optional(string, "nrg-digital")
    terraform_version              = optional(string, "1.5.2")
    terraform_tags                 = optional(list(string), [])
    source_control                 = object({
                                      repo              = string
                                      branch            = string
                                      oauth_token_id    = string
                                      working_directory = string
                                      infra_working_directory = optional(string, "")
                                    })
    additional_trigger_directories = optional(list(string), [])
    allow_destroy_plan             = optional(bool, true)
    auto_apply                     = optional(bool, false)
    admin_team_ids                 = optional(list(string), [])
    write_team_ids                 = optional(list(string), [])
    read_team_ids                  = optional(list(string), [])
    plan_team_ids                  = optional(list(string), [])
    infra_admin_team_ids           = optional(list(string), [])
    infra_write_team_ids           = optional(list(string), [])
    infra_read_team_ids            = optional(list(string), [])
    infra_plan_team_ids            = optional(list(string), [])    
    execution_mode                 = optional(string, "remote")
    agent_pool_id                  = optional(string, "apool-fQjdsM2PaS52DRf9")
    global_remote_state            = optional(bool, true)
    speculative_enabled            = optional(bool, true)
    structured_run_output_enabled  = optional(bool, true)
    aws_account_id                 = optional(string, "")
    aws_credentials                = optional(object({
                                          access_key_id     = optional(string, "")
                                          secret_access_key = optional(string, "")
                                        }), null)
    create_infra_workspaces        = optional(bool, true)
    terraform_infrastructure_tags  = optional(list(string), [])
    include_environments           = optional(bool, true)
    environments                   = optional(map(bool)
                                            ,  {dev = true, stage = true, prelive = true, prod = true, sandbox = false}
                                    )
    aws_account_id_list            = optional(object({
                                          dev      = string
                                          stage    = string
                                          prelive  = string
                                          prod     = string
                                          sandbox  = string
                                      }),  {dev = "", stage = "", prelive = "", prod = "", sandbox = ""}
                                    )                                    
    aws_credential_list            = optional(object({
                                           dev     = object({
                                                access_key_id     = string
                                                secret_access_key = string
                                              }),
                                           stage   = object({
                                                access_key_id     = string
                                                secret_access_key = string
                                              }),
                                           prelive = object({
                                                access_key_id     = string
                                                secret_access_key = string
                                              }),
                                           prod    = object({
                                                access_key_id     = string
                                                secret_access_key = string
                                              }), 
                                           sandbox = object({
                                                  access_key_id     = string
                                                  secret_access_key = string
                                            })
                                        }),  {dev = null, stage = null, prelive = null, prod = null, sandbox = null}
    )                                
  }))
  default = {
    de = {
      workspace_name          = "de",
      terraform_version       = "1.5.2",
      source_control = {
            repo              = "digital-it-apps/Digital-IT-Projects/_git/nrg-aws-infra"
            branch            = "master"
            oauth_token_id    = "ot-RF3P2ARWw9MAV2KW"
            working_directory = "nrg-aws-automation/terraform"
            infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
          }
      aws_account_id          = "555145400920",
      aws_credentials         = {
                                access_key_id     = "AKIAYCHXNYQVTX4WGXMQ"
                                secret_access_key = "DumySecretAccessKey"
                              }
      admin_team_ids          = ["team-6sYrZAm67zMt4b3X","team-od28jywssbdjrgXD"]
      aws_account_id_list     = {dev="555145400920", stage="262262043861", prelive="834019731457", prod="623893955691", sandbox=""} 
      aws_credential_list     =  {
                                  dev = {
                                         access_key_id     = "dev_access_key"
                                         secret_access_key = "dev_secret_key"                                    
                                  }
                                  stage = {
                                         access_key_id     = "stage_access_key"
                                         secret_access_key = "stage_secret_key"                                    
                                  }
                                  prelive = {
                                         access_key_id     = "prelive_access_key"
                                         secret_access_key = "prelive_secret_key"                                    
                                  }
                                  prod = {
                                         access_key_id     = "prod_access_key"
                                         secret_access_key = "prod_secret_key"                                    
                                  }
                                  sandbox = {
                                         access_key_id     = "sandbox_access_key"
                                         secret_access_key = "sandbox_secret_key"                                    
                                  }                                  
      }                       
    },
     test-stage = {
      workspace_name          = "test-stage",
      terraform_version       = "1.5.2",
      source_control = {
            repo              = "digital-it-apps/Digital-IT-Projects/_git/nrg-aws-infra"
            branch            = "master"
            oauth_token_id    = "ot-RF3P2ARWw9MAV2KW"
            working_directory = "nrg-aws-automation/terraform/test/stage"
            infra_working_directory = "nrg-aws-automation/terraform/infrastructure/test-stage"
          }
      aws_account_id          = "262262043000",
      aws_credentials         = {
                                access_key_id     = "AKIAYCHXNYQVTX4WGXMQ"
                                secret_access_key = "DumySecretAccessKey"
                              }
      include_environments = false
      terraform_tags       = ["ou:digital", "env:stage"]
      terraform_infrastructure_tags = ["ou:digital", "env:stage"]                        
    }
  }
}