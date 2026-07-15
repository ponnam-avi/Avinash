####################
# Create ADO Service Accounts Terraform Cloud Workspace
####################
module "aws_service_accounts" {
  source = "./modules/aws-workspace"

  workspace_name    = "aws-service-account"
  terraform_version = local.terraform_version.aws_service_accounts
  terraform_tags    = local.terraform_tags.aws_service_accounts

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["terraform-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]
  write_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/aws-service-accounts"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.identity
}

####################
# Create NRG Shared Network Terraform Cloud Workspace
####################
module "nrg_shared_network" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-shared-network"
  terraform_version = local.terraform_version.nrg_shared_network
  terraform_tags    = local.terraform_tags.nrg_shared_network

  allow_destroy_plan = true
  execution_mode     = "agent"
  agent_pool_id      = local.agent_pool_id

  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  # read_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]
  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-shared-network"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.shared_network
}

module "nrg_shared_network_core" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-shared-network-core"
  terraform_version = local.terraform_version.nrg_shared_network
  terraform_tags    = local.terraform_tags.nrg_shared_network

  allow_destroy_plan = true
  execution_mode     = "agent"
  agent_pool_id      = local.agent_pool_id

  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["business-devops"].id, tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["datalake-admins"].id]
  source_control = {
    repo              = local.terraform_core_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/infrastructure/nrg-shared-network-core"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.shared_network
}
####################
# Create nrg_shared_network_dev Workspace
####################
module "nrg_shared_network_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-shared-network-dev"
  terraform_version = local.terraform_version.nrg_shared_network_env
  terraform_tags    = local.terraform_tags.nrg_shared_network_env

  allow_destroy_plan            = true
  execution_mode                = "agent"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["business-devops"].id, tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  plan_team_ids            = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
  source_control = {
    repo              = local.terraform_core_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/infrastructure/nrg-shared-network-dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.shared_network
}
####################
# Create nrg_shared_network_stage Workspace
####################
module "nrg_shared_network_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-shared-network-stage"
  terraform_version = local.terraform_version.nrg_shared_network_env
  terraform_tags    = local.terraform_tags.nrg_shared_network_env

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["business-devops"].id, tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  plan_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
  source_control = {
    repo              = local.terraform_core_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/infrastructure/nrg-shared-network-stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.shared_network
}

####################
# Create nrg_shared_network_prelive Workspace
####################
module "nrg_shared_network_prelive" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-shared-network-prelive"
  terraform_version = local.terraform_version.nrg_shared_network_env
  terraform_tags    = local.terraform_tags.nrg_shared_network_env

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["business-devops"].id, tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  plan_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
  source_control = {
    repo              = local.terraform_core_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/infrastructure/nrg-shared-network-prelive"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.shared_network
}
####################
# Create nrg_shared_network_sandbox Workspace
####################
module "nrg_shared_network_sandbox" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-shared-network-sandbox"
  terraform_version = local.terraform_version.nrg_shared_network_env
  terraform_tags    = local.terraform_tags.nrg_shared_network_env

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["business-devops"].id, tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  plan_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
  source_control = {
    repo              = local.terraform_core_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/infrastructure/nrg-shared-network-sandbox"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.shared_network
}
####################
# Create nrg_shared_network_prod Workspace
####################
module "nrg_shared_network_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-shared-network-prod"
  terraform_version = local.terraform_version.nrg_shared_network_env
  terraform_tags    = local.terraform_tags.nrg_shared_network_env

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["business-devops"].id, tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  plan_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
  source_control = {
    repo              = local.terraform_core_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/infrastructure/nrg-shared-network-prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.shared_network
}
####################
# Create nrg_shared_network_prod_datalake Workspace
####################
module "nrg_shared_network_prod_datalake" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-shared-network-prod-datalake"
  terraform_version = local.terraform_version.nrg_shared_network_env
  terraform_tags    = local.terraform_tags.nrg_shared_network_env

  admin_team_ids = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids  = [tfe_team.nrg_terraform_teams["datalake-admins"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  source_control = {
    repo              = local.terraform_core_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/infrastructure/nrg-shared-network-prod-datalake"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.shared_network
}
####################
# Create nrg_shared_network_prod_digital Workspace
####################
module "nrg_shared_network_prod_digital" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-shared-network-prod-digital"
  terraform_version = local.terraform_version.nrg_shared_network_env
  terraform_tags    = local.terraform_tags.nrg_shared_network_env

  admin_team_ids = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids  = [tfe_team.nrg_terraform_teams["business-devops"].id, tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  source_control = {
    repo              = local.terraform_core_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/infrastructure/nrg-shared-network-prod-digital"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.shared_network
}
####################
# Create AWS SSO Terraform Cloud Workspace
####################
module "aws_sso" {
  source = "./modules/aws-workspace"

  workspace_name    = "aws-sso"
  terraform_version = local.terraform_version.aws_sso
  terraform_tags    = local.terraform_tags.aws_sso

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/aws-sso"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.master
}

####################
# Create Cloud Center of Excellence Governance Terraform Cloud Workspaces
####################
module "infrastructure_nrg_ccoe_governance" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-ccoe-governance"
  terraform_version = local.terraform_version.nrg_ccoe_governance
  terraform_tags    = local.terraform_tags.nrg_ccoe_governance

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-ccoe-governance"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_ccoe_governance
}
module "nrg_ccoe_governance" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-ccoe-governance"
  terraform_version = local.terraform_version.nrg_ccoe_governance
  terraform_tags    = local.terraform_tags.nrg_ccoe_governance

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]
  write_team_ids                = [tfe_team.nrg_terraform_teams["softserve-writers"].id]
  source_control = {
    repo              = local.terraform_core_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/nrg-ccoe-governance"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_ccoe_governance
}

module "infrastructure_nrg_ccoe_sandbox" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-ccoe-sandbox"
  terraform_version = local.terraform_version.nrg_ccoe_sandbox
  terraform_tags    = local.terraform_tags.nrg_ccoe_sandbox

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-ccoe-sandbox"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = var.nrg_ccoe_sandbox_id
}
module "nrg_ccoe_sandbox" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-ccoe-sandbox"
  terraform_version = local.terraform_version.nrg_ccoe_sandbox
  terraform_tags    = local.terraform_tags.nrg_ccoe_sandbox

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]
  write_team_ids                = [tfe_team.nrg_terraform_teams["softserve-writers"].id]
  source_control = {
    repo              = local.terraform_core_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/nrg-ccoe-sandbox"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = var.nrg_ccoe_sandbox_id
}


####################
# Create Business Solutions/CNI Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_cni_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-cni-dev"
  terraform_version = local.terraform_version.infrastructure_cni_dev
  terraform_tags    = local.terraform_tags.infrastructure_cni_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/cni-dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.cni_dev
}

module "infrastructure_cni_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-cni-prod"
  terraform_version = local.terraform_version.infrastructure_cni_prod
  terraform_tags    = local.terraform_tags.infrastructure_cni_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/cni-prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.cni_prod
}

module "infrastructure_cni_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-cni-stage"
  terraform_version = local.terraform_version.infrastructure_cni_stage
  terraform_tags    = local.terraform_tags.infrastructure_cni_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/cni-stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.cni_stage
}

####################
# Create Everything Energy Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_ee_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-ee-dev"
  terraform_version = local.terraform_version.infrastructure_ee_dev
  terraform_tags    = local.terraform_tags.infrastructure_ee_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/ee-dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.ee_dev
}

module "infrastructure_ee_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-ee-prod"
  terraform_version = local.terraform_version.infrastructure_ee_prod
  terraform_tags    = local.terraform_tags.infrastructure_ee_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/ee-prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.ee_prod
}

module "infrastructure_ee_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-ee-stage"
  terraform_version = local.terraform_version.infrastructure_ee_stage
  terraform_tags    = local.terraform_tags.infrastructure_ee_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/ee-stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.ee_stage
}

####################
# Create GMD Infrastructure Terraform Cloud Workspaces
####################
# module "infrastructure_gmd_dev" {
#   source = "./modules/aws-workspace"

#   workspace_name    = "infrastructure-gmd-dev"
#   terraform_version = local.terraform_version.infrastructure_gmd_dev
#   terraform_tags    = local.terraform_tags.infrastructure_gmd_dev

#   allow_destroy_plan            = true
#   execution_mode                = "remote"
#   global_remote_state           = true
#   speculative_enabled           = true
#   structured_run_output_enabled = true
#   admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
#   read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

#   source_control = {
#     repo              = local.terraform_repo
#     branch            = "master"
#     oauth_token_id    = local.vcs_oath_token_id
#     working_directory = "nrg-aws-automation/terraform/infrastructure/gmd-dev"
#   }

#   aws_credentials = local.aws_credentials
#   aws_account_id  = local.aws_account_id.gmd_dev
# }

####################
# Create NEI Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_nei_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nei-dev"
  terraform_version = local.terraform_version.infrastructure_nei_dev
  terraform_tags    = local.terraform_tags.infrastructure_nei_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nei-dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nei_dev
}

module "infrastructure_nei_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nei-prod"
  terraform_version = local.terraform_version.infrastructure_nei_prod
  terraform_tags    = local.terraform_tags.infrastructure_nei_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nei-prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nei_prod
}

module "infrastructure_nei_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nei-stage"
  terraform_version = local.terraform_version.infrastructure_nei_stage
  terraform_tags    = local.terraform_tags.infrastructure_nei_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nei-stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nei_stage
}

module "infrastructure_nei_sandbox" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nei-sandbox"
  terraform_version = local.terraform_version.infrastructure_nei_sandbox
  terraform_tags    = local.terraform_tags.infrastructure_nei_sandbox

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nei-sandbox"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nei_stage
}

####################
# Create NRG Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_nrg_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-dev"
  terraform_version = local.terraform_version.infrastructure_nrg_dev
  terraform_tags    = local.terraform_tags.infrastructure_nrg_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_dev
}

module "infrastructure_nrg_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-prod"
  terraform_version = local.terraform_version.infrastructure_nrg_prod
  terraform_tags    = local.terraform_tags.infrastructure_nrg_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_prod
}

module "infrastructure_nrg_sandbox" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-sandbox"
  terraform_version = local.terraform_version.infrastructure_nrg_sandbox
  terraform_tags    = local.terraform_tags.infrastructure_nrg_sandbox

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-sandbox"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_sandbox
}

module "infrastructure_nrg_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-stage"
  terraform_version = local.terraform_version.infrastructure_nrg_stage
  terraform_tags    = local.terraform_tags.infrastructure_nrg_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_stage
}

####################
# Create NRG Datalake Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_nrg_datalake_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-datalake-dev"
  terraform_version = local.terraform_version.infrastructure_nrg_datalake_dev
  terraform_tags    = local.terraform_tags.infrastructure_nrg_datalake_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-datalake-dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_dev
}

module "infrastructure_nrg_datalake_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-datalake-prod"
  terraform_version = local.terraform_version.infrastructure_nrg_datalake_prod
  terraform_tags    = local.terraform_tags.infrastructure_nrg_datalake_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-datalake-prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_prod
}

module "infrastructure_nrg_datalake_sandbox" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-datalake-sandbox"
  terraform_version = local.terraform_version.infrastructure_nrg_datalake_sandbox
  terraform_tags    = local.terraform_tags.infrastructure_nrg_datalake_sandbox

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-datalake-sandbox"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_sandbox
}

module "infrastructure_nrg_datalake_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-datalake-stage"
  terraform_version = local.terraform_version.infrastructure_nrg_datalake_stage
  terraform_tags    = local.terraform_tags.infrastructure_nrg_datalake_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-datalake-stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_stage
}

####################
# Create NRG PCI Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_nrg_pci_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-pci-prod"
  terraform_version = local.terraform_version.infrastructure_nrg_pci_prod
  terraform_tags    = local.terraform_tags.infrastructure_nrg_pci_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-pci-prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_pci_prod
}


####################
# Create NRG VDI DR Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_nrg_virtualdesktop_dr" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-virtualdesktop-dr"
  terraform_version = local.terraform_version.infrastructure_nrg_virtualdesktop_dr
  terraform_tags    = local.terraform_tags.infrastructure_nrg_virtualdesktop_dr

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-virtualdesktop-dr"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_virtualdesktop_dr
}

####################
# Create NRG SAP Finance Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_nrg_sap_finance" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-sap-finance"
  terraform_version = local.terraform_version.infrastructure_nrg_sap_finance
  terraform_tags    = local.terraform_tags.infrastructure_nrg_sap_finance

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-sap-finance"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_sap_finance
}

####################
# Create NRG NE Retail Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_ne_retail_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-ne-retail-dev"
  terraform_version = local.terraform_version.infrastructure_ne_retail_dev
  terraform_tags    = local.terraform_tags.infrastructure_ne_retail_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["neretail-admins"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/ne-retail-dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.ne_retail_dev
}

module "infrastructure_ne_retail_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-ne-retail-stage"
  terraform_version = local.terraform_version.infrastructure_ne_retail_stage
  terraform_tags    = local.terraform_tags.infrastructure_ne_retail_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["neretail-admins"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/ne-retail-stage"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.ne_retail_stage
}

module "infrastructure_ne_retail_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-ne-retail-prod"
  terraform_version = local.terraform_version.infrastructure_ne_retail_prod
  terraform_tags    = local.terraform_tags.infrastructure_ne_retail_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["neretail-admins"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/ne-retail-prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.ne_retail_prod
}

####################
# Create NRG DEHQ Retail Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_nrg_dehq_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-dehq-dev"
  terraform_version = local.terraform_version.infrastructure_nrg_dehq_dev
  terraform_tags    = local.terraform_tags.infrastructure_nrg_dehq_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["dehq-admins"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-dehq-dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_dehq_dev
}

module "infrastructure_nrg_dehq_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-dehq-stage"
  terraform_version = local.terraform_version.infrastructure_nrg_dehq_stage
  terraform_tags    = local.terraform_tags.infrastructure_nrg_dehq_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["dehq-admins"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-dehq-stage"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.nrg_dehq_stage
}

module "infrastructure_nrg_dehq_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-dehq-prod"
  terraform_version = local.terraform_version.infrastructure_nrg_dehq_prod
  terraform_tags    = local.terraform_tags.infrastructure_nrg_dehq_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["dehq-admins"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-dehq-prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_dehq_prod
}

####################
# Create Home Protection Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_homeprotection_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-homeprotection-dev"
  terraform_version = local.terraform_version.infrastructure_homeprotection_dev
  terraform_tags    = local.terraform_tags.infrastructure_homeprotection_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/homeprotection-dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.homeprotection_dev
}

module "infrastructure_homeprotection_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-homeprotection-stage"
  terraform_version = local.terraform_version.infrastructure_homeprotection_stage
  terraform_tags    = local.terraform_tags.infrastructure_homeprotection_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/homeprotection-stage"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.homeprotection_stage
}

module "infrastructure_homeprotection_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-homeprotection-prod"
  terraform_version = local.terraform_version.infrastructure_homeprotection_prod
  terraform_tags    = local.terraform_tags.infrastructure_homeprotection_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/homeprotection-prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.homeprotection_prod
}


####################
# Create de-canada Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_de_canada_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-de-canada-dev"
  terraform_version = local.terraform_version.infrastructure_de_canada_dev
  terraform_tags    = local.terraform_tags.infrastructure_de_canada_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]


  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/de-canada-dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.de_canada_dev
}

module "infrastructure_de_canada_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-de-canada-stage"
  terraform_version = local.terraform_version.infrastructure_de_canada_stage
  terraform_tags    = local.terraform_tags.infrastructure_de_canada_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/de-canada-stage"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.de_canada_stage
}
module "infrastructure_de_canada_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-de-canada-prod"
  terraform_version = local.terraform_version.infrastructure_de_canada_prod
  terraform_tags    = local.terraform_tags.infrastructure_de_canada_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/de-canada-prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.de_canada_prod
}

module "infrastructure_de_canada_prelive" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-de-canada-prelive"
  terraform_version = local.terraform_version.infrastructure_de_canada_prelive
  terraform_tags    = local.terraform_tags.infrastructure_de_canada_prelive

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/de-canada-prelive"
  }

  aws_credentials = local.aws_credentials_prelive
  aws_account_id  = local.aws_account_id.de_canada_prelive
}
####################
# Create de-canada  Project workspaces in Terraform Cloud
####################
module "de_canada_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "de-canada-dev"
  terraform_version = local.terraform_version.de_canada_dev
  terraform_tags    = local.terraform_tags.de_canada_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]
  write_team_ids                = [tfe_team.nrg_terraform_teams["devops-home-admin"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/de-canada/dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.de_canada_dev
}

module "de_canada_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "de-canada-stage"
  terraform_version = local.terraform_version.de_canada_stage
  terraform_tags    = local.terraform_tags.de_canada_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/de-canada/stage"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.de_canada_stage
}

module "de_canada_prelive" {
  source = "./modules/aws-workspace"

  workspace_name    = "de-canada-prelive"
  terraform_version = local.terraform_version.de_canada_prelive
  terraform_tags    = local.terraform_tags.de_canada_prelive

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/de-canada/prelive"
  }

  aws_credentials = local.aws_credentials_prelive
  aws_account_id  = local.aws_account_id.de_canada_prelive
}

module "de_canada_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "de-canada-prod"
  terraform_version = local.terraform_version.de_canada_prod
  terraform_tags    = local.terraform_tags.de_canada_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/de-canada/prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.de_canada_prod
}

####################
# Create GME Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_gme_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-gme-dev"
  terraform_version = local.terraform_version.infrastructure_gme_dev
  terraform_tags    = local.terraform_tags.infrastructure_gme_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]


  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/gme-dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.gme_dev
}

module "infrastructure_gme_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-gme-stage"
  terraform_version = local.terraform_version.infrastructure_gme_stage
  terraform_tags    = local.terraform_tags.infrastructure_gme_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/gme-stage"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.gme_stage
}
module "infrastructure_gme_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-gme-prod"
  terraform_version = local.terraform_version.infrastructure_gme_prod
  terraform_tags    = local.terraform_tags.infrastructure_gme_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/gme-prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.gme_prod
}

module "infrastructure_gme_prelive" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-gme-prelive"
  terraform_version = local.terraform_version.infrastructure_gme_prelive
  terraform_tags    = local.terraform_tags.infrastructure_gme_prelive

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/gme-prelive"
  }

  aws_credentials = local.aws_credentials_prelive
  aws_account_id  = local.aws_account_id.gme_prelive
}
####################
# Create gme  Project workspaces in Terraform Cloud
####################
module "gme_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "gme-dev"
  terraform_version = local.terraform_version.gme_dev
  terraform_tags    = local.terraform_tags.gme_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]
  write_team_ids                = [tfe_team.nrg_terraform_teams["devops-home-admin"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/gme/dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.gme_dev
}

module "gme_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "gme-stage"
  terraform_version = local.terraform_version.gme_stage
  terraform_tags    = local.terraform_tags.gme_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/gme/stage"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.gme_stage
}

module "gme_prelive" {
  source = "./modules/aws-workspace"

  workspace_name    = "gme-prelive"
  terraform_version = local.terraform_version.gme_prelive
  terraform_tags    = local.terraform_tags.gme_prelive

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/gme/prelive"
  }

  aws_credentials = local.aws_credentials_prelive
  aws_account_id  = local.aws_account_id.gme_prelive
}

module "gme_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "gme-prod"
  terraform_version = local.terraform_version.gme_prod
  terraform_tags    = local.terraform_tags.gme_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/gme/prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.gme_prod
}

####################
# Create Cirro Infrastructure Terraform Cloud Workspaces
####################
# module "infrastructure_cirro_dev" {
#   source = "./modules/aws-workspace"

#   workspace_name    = "infrastructure-cirro-dev"
#   terraform_version = local.terraform_version.infrastructure_cirro_dev
#   terraform_tags    = local.terraform_tags.infrastructure_cirro_dev

#   allow_destroy_plan            = true
#   execution_mode                = "remote"
#   global_remote_state           = true
#   speculative_enabled           = true
#   structured_run_output_enabled = true
#   admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
#   read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

#   source_control = {
#     repo              = local.terraform_repo
#     branch            = "master"
#     oauth_token_id    = local.vcs_oath_token_id
#     working_directory = "nrg-aws-automation/terraform/infrastructure/cirro-dev"
#   }

#   aws_credentials = local.aws_credentials_dev
#   aws_account_id  = local.aws_account_id.cirro_dev
# }

# module "infrastructure_cirro_stage" {
#   source = "./modules/aws-workspace"

#   workspace_name    = "infrastructure-cirro-stage"
#   terraform_version = local.terraform_version.infrastructure_cirro_stage
#   terraform_tags    = local.terraform_tags.infrastructure_cirro_stage

#   allow_destroy_plan            = true
#   execution_mode                = "remote"
#   global_remote_state           = true
#   speculative_enabled           = true
#   structured_run_output_enabled = true
#   admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
#   read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

#   source_control = {
#     repo              = local.terraform_repo
#     branch            = "master"
#     oauth_token_id    = local.vcs_oath_token_id
#     working_directory = "nrg-aws-automation/terraform/infrastructure/cirro-stage"
#   }

#   aws_credentials = local.aws_credentials_stage
#   aws_account_id  = local.aws_account_id.cirro_stage
# }

# module "infrastructure_cirro_prod" {
#   source = "./modules/aws-workspace"

#   workspace_name    = "infrastructure-cirro-prod"
#   terraform_version = local.terraform_version.infrastructure_cirro_prod
#   terraform_tags    = local.terraform_tags.infrastructure_cirro_prod

#   allow_destroy_plan            = true
#   execution_mode                = "remote"
#   global_remote_state           = true
#   speculative_enabled           = true
#   structured_run_output_enabled = true
#   admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
#   read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

#   source_control = {
#     repo              = local.terraform_repo
#     branch            = "master"
#     oauth_token_id    = local.vcs_oath_token_id
#     working_directory = "nrg-aws-automation/terraform/infrastructure/cirro-prod"
#   }

#   aws_credentials = local.aws_credentials_prod
#   aws_account_id  = local.aws_account_id.cirro_prod
# }
####################
# Create NRG CCR Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_nrg_ccr_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-ccr-dev"
  terraform_version = local.terraform_version.infrastructure_nrg_ccr_dev
  terraform_tags    = local.terraform_tags.infrastructure_nrg_ccr_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-ccr-dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_ccr_dev
}

module "infrastructure_nrg_ccr_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-ccr-stage"
  terraform_version = local.terraform_version.infrastructure_nrg_ccr_stage
  terraform_tags    = local.terraform_tags.infrastructure_nrg_ccr_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-ccr-stage"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.nrg_ccr_stage
}

module "infrastructure_nrg_ccr_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-ccr-prod"
  terraform_version = local.terraform_version.infrastructure_nrg_ccr_prod
  terraform_tags    = local.terraform_tags.infrastructure_nrg_ccr_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-ccr-prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_ccr_prod
}

####################
# Create NRG Shared Tooling Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_nrg_shared_tooling_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-shared-tooling-dev"
  terraform_version = local.terraform_version.infrastructure_nrg_shared_tooling_dev
  terraform_tags    = local.terraform_tags.infrastructure_nrg_shared_tooling_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-shared-tooling-dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_dev
}

module "infrastructure_nrg_shared_tooling_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-shared-tooling-prod"
  terraform_version = local.terraform_version.infrastructure_nrg_shared_tooling_prod
  terraform_tags    = local.terraform_tags.infrastructure_nrg_shared_tooling_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-shared-tooling-prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_prod
}

####################
# Create NRG Archive Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_nrg_archive" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-archive"
  terraform_version = local.terraform_version.infrastructure_nrg_archive
  terraform_tags    = local.terraform_tags.infrastructure_nrg_archive

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  # read_team_ids                 = [tfe_team.nrg_terraform_teams["infrastructure-admins"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-archive"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_archive
}

module "infrastructure_nrg_shared_infra_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-shared-infra-dev"
  terraform_version = local.terraform_version.infrastructure_nrg_shared_infra_dev
  terraform_tags    = local.terraform_tags.infrastructure_nrg_shared_infra_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  # read_team_ids                 = [tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-shared-infra-dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_shared_infra_dev
}

module "infrastructure_nrg_shared_infra_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-shared-infra-prod"
  terraform_version = local.terraform_version.infrastructure_nrg_shared_infra_prod
  terraform_tags    = local.terraform_tags.infrastructure_nrg_shared_infra_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  #read_team_ids                 = [tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-shared-infra-prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_shared_infra_prod
}
/*
####################
# Create NRG Janis Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_nrg_janis_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-janis-dev"
  terraform_version = local.terraform_version.infrastructure_nrg_janis_dev
  terraform_tags    = local.terraform_tags.infrastructure_nrg_janis_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-janis-dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_janis_dev
}
*/
####################
# Create Reliant Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_reliant_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-reliant-dev"
  terraform_version = local.terraform_version.infrastructure_reliant_dev
  terraform_tags    = local.terraform_tags.infrastructure_reliant_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/reliant-dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.reliant_dev
}

module "infrastructure_reliant_prelive" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-reliant-prelive"
  terraform_version = local.terraform_version.infrastructure_reliant_prelive
  terraform_tags    = local.terraform_tags.infrastructure_reliant_prelive

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/reliant-prelive"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.reliant_prelive
}

module "infrastructure_reliant_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-reliant-prod"
  terraform_version = local.terraform_version.infrastructure_reliant_prod
  terraform_tags    = local.terraform_tags.infrastructure_reliant_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/reliant-prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.reliant_prod
}

module "infrastructure_reliant_sandbox" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-reliant-sandbox"
  terraform_version = local.terraform_version.infrastructure_reliant_sandbox
  terraform_tags    = local.terraform_tags.infrastructure_reliant_sandbox

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/reliant-sandbox"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.reliant_sandbox
}

module "infrastructure_reliant_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-reliant-stage"
  terraform_version = local.terraform_version.infrastructure_reliant_stage
  terraform_tags    = local.terraform_tags.infrastructure_reliant_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/reliant-stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.reliant_stage
}

####################
# Create Core Identity Infrastructure Terraform Cloud Workspaces
#####################
module "infrastructure_nrg_core_identity" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-core-identity"
  terraform_version = local.terraform_version.infrastructure_nrg_core_identity
  terraform_tags    = local.terraform_tags.infrastructure_nrg_core_identity

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-core-identity"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_core_identity
}

####################
# Create Business Solutions/CNI Project workspaces in Terraform Cloud
####################
module "cni_businessapi_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "cni-businessapi-dev"
  terraform_version = local.terraform_version.cni_businessapi_dev
  terraform_tags    = local.terraform_tags.cni_businessapi_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/cni-businessapi/dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.cni_dev
}

module "cni_businessapi_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "cni-businessapi-prod"
  terraform_version = local.terraform_version.cni_businessapi_prod
  terraform_tags    = local.terraform_tags.cni_businessapi_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/cni-businessapi/prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.cni_prod
}

module "cni_businessapi_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "cni-businessapi-stage"
  terraform_version = local.terraform_version.cni_businessapi_stage
  terraform_tags    = local.terraform_tags.cni_businessapi_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/cni-businessapi/stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.cni_stage
}
####################
# Create Business Solutions/NRG API Project workspaces in Terraform Cloud
####################
module "nrg_api_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-api-dev"
  terraform_version = local.terraform_version.nrg_api_dev
  terraform_tags    = local.terraform_tags.nrg_api_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  write_team_ids                = [tfe_team.nrg_terraform_teams["deb-digital-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-api/dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_dehq_dev
}

module "nrg_api_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-api-prod"
  terraform_version = local.terraform_version.nrg_api_prod
  terraform_tags    = local.terraform_tags.nrg_api_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  write_team_ids                = [tfe_team.nrg_terraform_teams["deb-digital-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-api/prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_dehq_prod
}

module "nrg_api_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-api-stage"
  terraform_version = local.terraform_version.nrg_api_stage
  terraform_tags    = local.terraform_tags.nrg_api_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  write_team_ids                = [tfe_team.nrg_terraform_teams["deb-digital-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-api/stage"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.nrg_dehq_stage
}

####################
# Create Everything Energy Project workspaces in Terraform Cloud
####################
module "ee_compareplans_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "ee-compareplans-dev"
  terraform_version = local.terraform_version.ee_compareplans_dev
  terraform_tags    = local.terraform_tags.ee_compareplans_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/ee-compareplans/dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.ee_dev
}

module "ee_compareplans_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "ee-compareplans-prod"
  terraform_version = local.terraform_version.ee_compareplans_prod
  terraform_tags    = local.terraform_tags.ee_compareplans_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/ee-compareplans/prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.ee_prod
}

module "ee_compareplans_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "ee-compareplans-stage"
  terraform_version = local.terraform_version.ee_compareplans_stage
  terraform_tags    = local.terraform_tags.ee_compareplans_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/ee-compareplans/stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.ee_stage
}

####################
# Create GMD Project workspaces
####################
# module "gmd_retailchoice_dev" {
#   source = "./modules/aws-workspace"

#   workspace_name    = "gmd-retailchoice-dev"
#   terraform_version = local.terraform_version.gmd_retailchoice_dev
#   terraform_tags    = local.terraform_tags.gmd_retailchoice_dev

#   allow_destroy_plan            = true
#   execution_mode                = "remote"
#   global_remote_state           = true
#   speculative_enabled           = true
#   structured_run_output_enabled = true
#   admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
#   read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

#   source_control = {
#     repo              = local.terraform_repo
#     branch            = "master"
#     oauth_token_id    = local.vcs_oath_token_id
#     working_directory = "nrg-aws-automation/terraform/gmd-retailchoice/dev"
#   }

#   aws_credentials = local.aws_credentials
#   aws_account_id  = local.aws_account_id.gmd_dev
# }

####################
# Create NEI Project workspaces
####################
module "nei_simplysmart_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nei-simplysmart-dev"
  terraform_version = local.terraform_version.nei_simplysmart_dev
  terraform_tags    = local.terraform_tags.nei_simplysmart_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nei-simplysmart/dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nei_dev
}

module "nei_simplysmart_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nei-simplysmart-prod"
  terraform_version = local.terraform_version.nei_simplysmart_prod
  terraform_tags    = local.terraform_tags.nei_simplysmart_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nei-simplysmart/prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nei_prod
}

module "nei_simplysmart_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "nei-simplysmart-stage"
  terraform_version = local.terraform_version.nei_simplysmart_stage
  terraform_tags    = local.terraform_tags.nei_simplysmart_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nei-simplysmart/stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nei_stage
}

####################
# Create NRG AEM Terraform Cloud Workspaces
####################
module "nrg_aem_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-aem-dev"
  terraform_version = local.terraform_version.nrg_aem_dev
  terraform_tags    = local.terraform_tags.nrg_aem_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-aem/dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_dev
}

####################
# Create NRG PCI - Genesys Purecloud Integration Terraform Cloud Workspace
####################
module "nrg_genesys_purecloud_integration" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-genesys-purecloud-integration"
  terraform_version = local.terraform_version.nrg_genesys_purecloud_integration
  terraform_tags    = local.terraform_tags.nrg_genesys_purecloud_integration

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true

  admin_team_ids = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids  = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-genesys-purecloud-integration"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_pci_prod
}

####################
# Create NRG Shared Wintel Terraform Cloud Workspace
####################
module "nrg_shared_wintel" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-wintel"
  terraform_version = local.terraform_version.nrg_shared_wintel
  terraform_tags    = local.terraform_tags.nrg_shared_wintel

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["business-devops"].id, tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-shared-wintel"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.shared_network
}

####################
# Create NRG Shared SSL Certs Terraform Cloud Workspace
####################
module "nrg_shared_ssl_certs" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-ssl-certs"
  terraform_version = local.terraform_version.nrg_shared_ssl_certs
  terraform_tags    = local.terraform_tags.nrg_shared_ssl_certs

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]
  write_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["business-devops"].id]


  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-shared-ssl-certs"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.shared_network
}

####################
# Create NRG Sitecore Project workspaces
####################
module "nrg_sitecore_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-sitecore-dev"
  terraform_version = local.terraform_version.nrg_sitecore_dev
  terraform_tags    = local.terraform_tags.nrg_sitecore_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-sitecore/dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_dev
}

module "nrg_sitecore_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-sitecore-prod"
  terraform_version = local.terraform_version.nrg_sitecore_prod
  terraform_tags    = local.terraform_tags.nrg_sitecore_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-sitecore/prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_prod
}

module "nrg_sitecore_sandbox" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-sitecore-sandbox"
  terraform_version = local.terraform_version.nrg_sitecore_sandbox
  terraform_tags    = local.terraform_tags.nrg_sitecore_sandbox

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-sitecore/sandbox"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_sandbox
}

module "nrg_sitecore_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-sitecore-stage"
  terraform_version = local.terraform_version.nrg_sitecore_stage
  terraform_tags    = local.terraform_tags.nrg_sitecore_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-sitecore/stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_stage
}

####################
# Create NRG Datalake Project workspaces
####################
module "nrg_datalake_data_marketplace_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-datalake-data-marketplace-dev"
  terraform_version = local.terraform_version.nrg_datalake_data_marketplace_dev
  terraform_tags    = local.terraform_tags.nrg_datalake_data_marketplace_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.datalake_eda_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/nrg-datalake-data-marketplace/dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_dev
}

module "nrg_datalake_data_marketplace_poc" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-datalake-data-marketplace-poc"
  terraform_version = local.terraform_version.nrg_datalake_data_marketplace_poc
  terraform_tags    = local.terraform_tags.nrg_datalake_data_marketplace_poc

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-datalake-data-marketplace-poc"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_sandbox
}

module "nrg_datalake_data_marketplace_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-datalake-data-marketplace-prod"
  terraform_version = local.terraform_version.nrg_datalake_data_marketplace_prod
  terraform_tags    = local.terraform_tags.nrg_datalake_data_marketplace_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.datalake_eda_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/nrg-datalake-data-marketplace/prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_prod
}

module "nrg_datalake_data_marketplace_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-datalake-data-marketplace-stage"
  terraform_version = local.terraform_version.nrg_datalake_data_marketplace_stage
  terraform_tags    = local.terraform_tags.nrg_datalake_data_marketplace_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.datalake_eda_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/nrg-datalake-data-marketplace/stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_stage
}

module "nrg_databricks_poc" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-databricks-poc"
  terraform_version = local.terraform_version.nrg_databricks_poc


  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-databricks-poc"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_sandbox
}

module "nrg_aws_datalake_poc" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-datalake-dev"
  terraform_version = local.terraform_version.nrg_aws_datalake_poc
  terraform_tags    = local.terraform_tags.nrg_aws_datalake_poc

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.datalake_eda_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/nrg-datalake/dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_dev
}

module "nrg_datalake_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-datalake-prod"
  terraform_version = local.terraform_version.nrg_datalake_prod
  terraform_tags    = local.terraform_tags.nrg_datalake_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.datalake_eda_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/nrg-datalake/prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_prod
}

module "nrg_datalake_sandbox" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-datalake-sandbox"
  terraform_version = local.terraform_version.nrg_datalake_sandbox
  terraform_tags    = local.terraform_tags.nrg_datalake_sandbox

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.datalake_eda_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/nrg-datalake/sandbox"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_sandbox
}

module "nrg_datalake_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-datalake-stage"
  terraform_version = local.terraform_version.nrg_datalake_stage
  terraform_tags    = local.terraform_tags.nrg_datalake_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.datalake_eda_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/nrg-datalake/stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_stage
}

####################
# Create NRG VDI DR Project workspaces
####################
module "nrg_virtualdesktop_dr" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg_virtualdesktop_dr"
  terraform_version = local.terraform_version.nrg_virtualdesktop_dr
  terraform_tags    = local.terraform_tags.nrg_virtualdesktop_dr

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-virtualdesktop-dr"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_virtualdesktop_dr
}

####################
# Create NRG SAP Finance Project workspaces
####################
module "nrg_sap_finance" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-sap-finance"
  terraform_version = local.terraform_version.nrg_sap_finance
  terraform_tags    = local.terraform_tags.nrg_sap_finance

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-sap-finance"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_sap_finance
}
/*
####################
# Create NRG Janis workspaces
####################
module "nrg_janis_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-janis-dev"
  terraform_version = local.terraform_version.nrg_janis_dev
  terraform_tags    = local.terraform_tags.nrg_janis_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-janis-dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_janis_dev
}
*/
####################
# Create NRG Databricks Project workspaces
####################
module "nrg_databricks_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-databricks-dev"
  terraform_version = local.terraform_version.nrg_databricks_dev
  terraform_tags    = local.terraform_tags.nrg_databricks_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.datalake_eda_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/nrg-databricks/dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_dev
}
module "nrg_databricks_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-databricks-stage"
  terraform_version = local.terraform_version.nrg_databricks_stage
  terraform_tags    = local.terraform_tags.nrg_databricks_stage


  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.datalake_eda_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/nrg-databricks/stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_stage
}
module "nrg_databricks_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-databricks-prod"
  terraform_version = local.terraform_version.nrg_databricks_prod
  terraform_tags    = local.terraform_tags.nrg_databricks_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.datalake_eda_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/nrg-databricks/prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_prod
}
module "nrg_databricks_sandbox" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-databricks-sandbox"
  terraform_version = local.terraform_version.nrg_databricks_sandbox
  terraform_tags    = local.terraform_tags.nrg_databricks_sandbox

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.datalake_eda_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/nrg-databricks/sandbox"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_sandbox
}
module "nrg_databricks_unity" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-databricks-unity"
  terraform_version = local.terraform_version.nrg_databricks_prod
  terraform_tags    = local.terraform_tags.nrg_databricks_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["datalake-readers"].id]

  source_control = {
    repo              = local.datalake_eda_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/nrg-databricks/unity"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_datalake_prod
}
####################
# Create NRG Weekly Summary Email Project workspaces
####################
module "nrg_weekly_summary_email_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-weekly-summary-email-dev"
  terraform_version = local.terraform_version.nrg_weekly_summary_email_dev
  terraform_tags    = local.terraform_tags.nrg_weekly_summary_email_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-weekly-summary-email/dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_dev
}

module "nrg_weekly_summary_email_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-weekly-summary-email-stage"
  terraform_version = local.terraform_version.nrg_weekly_summary_email_stage
  terraform_tags    = local.terraform_tags.nrg_weekly_summary_email_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-weekly-summary-email/stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_stage
}

module "nrg_weekly_summary_email_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-weekly-summary-email-prod"
  terraform_version = local.terraform_version.nrg_weekly_summary_email_prod
  terraform_tags    = local.terraform_tags.nrg_weekly_summary_email_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-weekly-summary-email/prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_prod
}

####################
# Create Reliant Online Enrollment Project workspaces
####################
module "reliant_online_enrollment_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "reliant-online-enrollment-dev"
  terraform_version = local.terraform_version.reliant_online_enrollment_dev
  terraform_tags    = local.terraform_tags.reliant_online_enrollment_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/reliant-online-enrollment/dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.reliant_dev
}

module "reliant_online_enrollment_prelive" {
  source = "./modules/aws-workspace"

  workspace_name    = "reliant-online-enrollment-prelive"
  terraform_version = local.terraform_version.reliant_online_enrollment_prelive
  terraform_tags    = local.terraform_tags.reliant_online_enrollment_prelive

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]
  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/reliant-online-enrollment/prelive"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.reliant_prelive
}

module "reliant_online_enrollment_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "reliant-online-enrollment-prod"
  terraform_version = local.terraform_version.reliant_online_enrollment_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/reliant-online-enrollment/prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.reliant_prod
}

module "reliant_online_enrollment_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "reliant-online-enrollment-stage"
  terraform_version = local.terraform_version.reliant_online_enrollment_stage
  terraform_tags    = local.terraform_tags.reliant_online_enrollment_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/reliant-online-enrollment/stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.reliant_stage
}

####################
# Create NRG NE Retail Project workspaces
####################
module "ne_retail_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "ne-retail-dev"
  terraform_version = local.terraform_version.ne_retail_dev
  terraform_tags    = local.terraform_tags.ne_retail_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["neretail-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["neretail-readers"].id]

  source_control = {
    repo              = local.northeast_it_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.ne_retail_dev
}

module "ne_retail_pt" {
  source = "./modules/aws-workspace"

  workspace_name    = "ne-retail-pt"
  terraform_version = local.terraform_version.ne_retail_stage
  terraform_tags    = local.terraform_tags.ne_retail_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["neretail-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["neretail-readers"].id]

  source_control = {
    repo              = local.northeast_it_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.ne_retail_stage
}

module "ne_retail_qa" {
  source = "./modules/aws-workspace"

  workspace_name    = "ne-retail-qa"
  terraform_version = local.terraform_version.ne_retail_stage
  terraform_tags    = local.terraform_tags.ne_retail_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["neretail-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["neretail-readers"].id]

  source_control = {
    repo              = local.northeast_it_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.ne_retail_stage
}

module "ne_retail_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "ne-retail-prod"
  terraform_version = local.terraform_version.ne_retail_prod
  terraform_tags    = local.terraform_tags.ne_retail_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["neretail-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["neretail-readers"].id]

  source_control = {
    repo              = local.northeast_it_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.ne_retail_prod
}

####################
# Create DEHQ Project workspaces
####################
module "nrg_dehq_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-dehq-dev"
  terraform_version = local.terraform_version.nrg_dehq_dev
  terraform_tags    = local.terraform_tags.nrg_dehq_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["dehq-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["dehq-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-dehq/dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_dehq_dev
}

module "nrg_dehq_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-dehq-stage"
  terraform_version = local.terraform_version.nrg_dehq_stage
  terraform_tags    = local.terraform_tags.nrg_dehq_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["dehq-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["dehq-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-dehq/stage"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.nrg_dehq_stage
}

module "nrg_dehq_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-dehq-prod"
  terraform_version = local.terraform_version.nrg_dehq_prod
  terraform_tags    = local.terraform_tags.nrg_dehq_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["dehq-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["dehq-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-dehq/prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_dehq_prod
}

####################
# Create Home Protection Project workspaces
####################
module "nrgp_hpwl_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrgp-hpwl-dev"
  terraform_version = local.terraform_version.nrgp_hpwl_dev
  terraform_tags    = local.terraform_tags.nrgp_hpwl_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrgp-hpwl/dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.homeprotection_dev
}

module "nrgp_hpwl_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrgp-hpwl-stage"
  terraform_version = local.terraform_version.nrgp_hpwl_stage
  terraform_tags    = local.terraform_tags.nrgp_hpwl_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrgp-hpwl/stage"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.homeprotection_stage
}

module "nrgp_hpwl_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrgp-hpwl-prod"
  terraform_version = local.terraform_version.nrgp_hpwl_prod
  terraform_tags    = local.terraform_tags.nrgp_hpwl_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrgp-hpwl/prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.homeprotection_prod
}

module "nrgp_oam_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrgp-oam-dev"
  terraform_version = local.terraform_version.nrgp_hpwl_dev
  terraform_tags    = local.terraform_tags.nrgp_hpwl_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrgp-oam/dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.homeprotection_dev
}

module "nrgp_oam_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrgp-oam-stage"
  terraform_version = local.terraform_version.nrgp_hpwl_stage
  terraform_tags    = local.terraform_tags.nrgp_hpwl_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrgp-oam/stage"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.homeprotection_stage
}

module "nrgp_oam_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrgp-oam-prod"
  terraform_version = local.terraform_version.nrgp_hpwl_prod
  terraform_tags    = local.terraform_tags.nrgp_hpwl_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrgp-oam/prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.homeprotection_prod
}

####################
# Create Cirro Project workspaces
####################
# module "cirro_dev" {
#   source = "./modules/aws-workspace"

#   workspace_name    = "cirro-dev"
#   terraform_version = local.terraform_version.cirro_dev
#   terraform_tags    = local.terraform_tags.cirro_dev

#   allow_destroy_plan            = true
#   execution_mode                = "remote"
#   global_remote_state           = true
#   speculative_enabled           = true
#   structured_run_output_enabled = true
#   admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
#   read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

#   source_control = {
#     repo              = local.terraform_repo
#     branch            = "master"
#     oauth_token_id    = local.vcs_oath_token_id
#     working_directory = "nrg-aws-automation/terraform/cirro/dev"
#   }

#   aws_credentials = local.aws_credentials_dev
#   aws_account_id  = local.aws_account_id.cirro_dev
# }

# module "cirro_stage" {
#   source = "./modules/aws-workspace"

#   workspace_name    = "cirro-stage"
#   terraform_version = local.terraform_version.cirro_stage
#   terraform_tags    = local.terraform_tags.cirro_stage

#   allow_destroy_plan            = true
#   execution_mode                = "remote"
#   global_remote_state           = true
#   speculative_enabled           = true
#   structured_run_output_enabled = true
#   admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
#   read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

#   source_control = {
#     repo              = local.terraform_repo
#     branch            = "master"
#     oauth_token_id    = local.vcs_oath_token_id
#     working_directory = "nrg-aws-automation/terraform/cirro/stage"
#   }

#   aws_credentials = local.aws_credentials_stage
#   aws_account_id  = local.aws_account_id.cirro_stage
# }

# module "cirro_prod" {
#   source = "./modules/aws-workspace"

#   workspace_name    = "cirro-prod"
#   terraform_version = local.terraform_version.cirro_prod
#   terraform_tags    = local.terraform_tags.cirro_prod

#   allow_destroy_plan            = true
#   execution_mode                = "remote"
#   global_remote_state           = true
#   speculative_enabled           = true
#   structured_run_output_enabled = true
#   admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
#   read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

#   source_control = {
#     repo              = local.terraform_repo
#     branch            = "master"
#     oauth_token_id    = local.vcs_oath_token_id
#     working_directory = "nrg-aws-automation/terraform/cirro/prod"
#   }

#   aws_credentials = local.aws_credentials_prod
#   aws_account_id  = local.aws_account_id.cirro_prod
# }
####################
# Create NRG CCR Project workspaces
####################
module "nrg_ccr_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-ccr-dev"
  terraform_version = local.terraform_version.nrg_ccr_dev
  terraform_tags    = local.terraform_tags.nrg_ccr_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-ccr-ccaas/dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_ccr_dev
}

module "nrg_ccr_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-ccr-stage"
  terraform_version = local.terraform_version.nrg_ccr_stage
  terraform_tags    = local.terraform_tags.nrg_ccr_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-ccr-ccaas/stage"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = local.aws_account_id.nrg_ccr_stage
}

module "nrg_ccr_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-ccr-prod"
  terraform_version = local.terraform_version.nrg_ccr_prod
  terraform_tags    = local.terraform_tags.nrg_ccr_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-ccr-ccaas/prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_ccr_prod
}

####################
# Create NRG Shared Tooling Project workspaces
####################
module "nrg_shared_tooling_common_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-tooling-common-dev"
  terraform_version = local.terraform_version.nrg_shared_tooling_dev
  terraform_tags    = local.terraform_tags.nrg_shared_tooling_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["digital-writers"].id, tfe_team.nrg_terraform_teams["devops-home-admin"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["devops-home-reader"].id]

  source_control = {
    repo              = local.terraform_shared_tooling_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/common/dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_dev
}

module "nrg_shared_tooling_digital_home_dev_ecr" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-tooling-digital-home-dev-ecr"
  terraform_version = local.terraform_version.nrg_shared_tooling_dev
  terraform_tags    = local.terraform_tags.nrg_shared_tooling_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["digital-writers"].id, tfe_team.nrg_terraform_teams["devops-home-admin"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["devops-home-reader"].id]

  source_control = {
    repo              = local.terraform_shared_tooling_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/digital-home/dev/ecr"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_dev
}

module "nrg_shared_tooling_digital_home_dev_dynatrace" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-tooling-digital-home-dev-dynatrace"
  terraform_version = local.terraform_version.nrg_shared_tooling_dev
  terraform_tags    = local.terraform_tags.nrg_shared_tooling_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["digital-writers"].id, tfe_team.nrg_terraform_teams["devops-home-admin"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["devops-home-reader"].id]

  source_control = {
    repo              = local.terraform_shared_tooling_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/digital-home/dev/dynatrace"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_dev
}

module "nrg_shared_tooling_digital_home_dev_image_builder" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-tooling-digital-home-dev-image-builder"
  terraform_version = local.terraform_version.nrg_shared_tooling_dev
  terraform_tags    = local.terraform_tags.nrg_shared_tooling_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["digital-writers"].id, tfe_team.nrg_terraform_teams["devops-home-admin"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["devops-home-reader"].id]

  source_control = {
    repo              = local.terraform_shared_tooling_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/digital-home/dev/image-builder"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_dev
}

module "nrg_shared_tooling_services_dev_ecr" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-tooling-services-dev-ecr"
  terraform_version = local.terraform_version.nrg_shared_tooling_dev
  terraform_tags    = local.terraform_tags.nrg_shared_tooling_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["devops-home-reader"].id]

  source_control = {
    repo              = local.terraform_shared_tooling_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/services/dev/ecr"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_dev
}

module "nrg_shared_tooling_services_dev_dynatrace" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-tooling-services-dev-dynatrace"
  terraform_version = local.terraform_version.nrg_shared_tooling_dev
  terraform_tags    = local.terraform_tags.nrg_shared_tooling_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["devops-home-reader"].id]

  source_control = {
    repo              = local.terraform_shared_tooling_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/services/dev/dynatrace"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_dev
}

module "nrg_shared_tooling_services_dev_image_builder" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-tooling-services-dev-image-builder"
  terraform_version = local.terraform_version.nrg_shared_tooling_dev
  terraform_tags    = local.terraform_tags.nrg_shared_tooling_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["devops-home-reader"].id]

  source_control = {
    repo              = local.terraform_shared_tooling_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/services/dev/image-builder"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_dev
}

module "nrg_shared_tooling_common_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-tooling-common-prod"
  terraform_version = local.terraform_version.nrg_shared_tooling_prod
  terraform_tags    = local.terraform_tags.nrg_shared_tooling_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["digital-writers"].id, tfe_team.nrg_terraform_teams["devops-home-admin"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["devops-home-reader"].id]

  source_control = {
    repo              = local.terraform_shared_tooling_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/common/prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_prod
}

module "nrg_shared_tooling_digital_home_prod_ecr" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-tooling-digital-home-prod-ecr"
  terraform_version = local.terraform_version.nrg_shared_tooling_prod
  terraform_tags    = local.terraform_tags.nrg_shared_tooling_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id, tfe_team.nrg_terraform_teams["devops-home-admin"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["devops-home-reader"].id]

  source_control = {
    repo              = local.terraform_shared_tooling_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/digital-home/prod/ecr"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_prod
}

module "nrg_shared_tooling_digital_home_prod_dynatrace" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-tooling-digital-home-prod-dynatrace"
  terraform_version = local.terraform_version.nrg_shared_tooling_prod
  terraform_tags    = local.terraform_tags.nrg_shared_tooling_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id, tfe_team.nrg_terraform_teams["devops-home-admin"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["devops-home-reader"].id]

  source_control = {
    repo              = local.terraform_shared_tooling_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/digital-home/prod/dynatrace"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_prod
}

module "nrg_shared_tooling_digital_home_prod_image_builder" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-tooling-digital-home-prod-image-builder"
  terraform_version = local.terraform_version.nrg_shared_tooling_prod
  terraform_tags    = local.terraform_tags.nrg_shared_tooling_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id, tfe_team.nrg_terraform_teams["devops-home-admin"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["devops-home-reader"].id]

  source_control = {
    repo              = local.terraform_shared_tooling_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/digital-home/prod/image-builder"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_prod
}


module "nrg_shared_tooling_services_prod_ecr" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-tooling-services-prod-ecr"
  terraform_version = local.terraform_version.nrg_shared_tooling_prod
  terraform_tags    = local.terraform_tags.nrg_shared_tooling_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["devops-home-reader"].id]

  source_control = {
    repo              = local.terraform_shared_tooling_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/services/prod/ecr"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_prod
}

module "nrg_shared_tooling_services_prod_dynatrace" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-tooling-services-prod-dynatrace"
  terraform_version = local.terraform_version.nrg_shared_tooling_prod
  terraform_tags    = local.terraform_tags.nrg_shared_tooling_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["devops-home-reader"].id]

  source_control = {
    repo              = local.terraform_shared_tooling_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/services/prod/dynatrace"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_prod
}

module "nrg_shared_tooling_services_prod_image_builder" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-tooling-services-prod-image-builder"
  terraform_version = local.terraform_version.nrg_shared_tooling_prod
  terraform_tags    = local.terraform_tags.nrg_shared_tooling_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["devops-home-reader"].id]

  source_control = {
    repo              = local.terraform_shared_tooling_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/services/prod/image-builder"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_shared_tooling_prod
}

####################
# Create Terraform base accounts Infrastructure Terraform Cloud Workspaces
####################
module "infrastructure_nrg_terraform_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-terraform-dev"
  terraform_version = local.terraform_version.infrastructure_nrg_terraform_dev
  terraform_tags    = local.terraform_tags.infrastructure_nrg_terraform_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]


  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-terraform-dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = var.nrg_terraform_dev_id
}

module "infrastructure_nrg_terraform_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-cloudops-testing-spoke"
  terraform_version = local.terraform_version.infrastructure_nrg_terraform_stage
  terraform_tags    = local.terraform_tags.infrastructure_nrg_terraform_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]


  source_control = {
    repo              = local.terraform_repo
    branch            = "cloudops-testing"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/cloudops-testing-spoke"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = var.nrg_terraform_stage_id
}

module "infrastructure_cloudops_testing" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-cloudops-testing"
  terraform_version = local.terraform_version.infrastructure_cloudops_testing
  terraform_tags    = local.terraform_tags.infrastructure_cloudops_testing

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]


  source_control = {
    repo              = local.terraform_repo
    branch            = "cloudops-testing"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/cloudops-testing"
  }

  aws_credentials = local.aws_credentials_stage
  aws_account_id  = var.cloudops_testing
}
####################
# Create Arhive and DE DC migration workspaces
####################
module "nrg_archive" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-archive"
  terraform_version = local.terraform_version.nrg_archive
  terraform_tags    = local.terraform_tags.nrg_archive

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  #read_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-archive"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_archive
}

module "nrg_shared_infra_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-infra-dev"
  terraform_version = local.terraform_version.nrg_shared_infra_dev
  terraform_tags    = local.terraform_tags.nrg_shared_infra_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  #read_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]

  source_control = {
    repo              = local.terraform_linux_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-shared-infra-dev"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = local.aws_account_id.nrg_shared_infra_dev
}

module "nrg_shared_infra_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-shared-infra-prod"
  terraform_version = local.terraform_version.nrg_shared_infra_prod
  terraform_tags    = local.terraform_tags.nrg_shared_infra_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  #read_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]

  source_control = {
    repo              = local.terraform_linux_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-shared-infra-prod"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_shared_infra_prod
}

module "nrg_server_infra_non_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-server-infra-non-prod"
  terraform_version = local.terraform_version.nrg_server_infra_non_prod
  terraform_tags    = local.terraform_tags.nrg_server_infra_non_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  #read_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]

  source_control = {
    repo              = local.terraform_linux_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-server-infra-non-prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_shared_infra_dev
}

module "nrg_server_infra_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-server-infra-prod"
  terraform_version = local.terraform_version.nrg-server-infra-prod
  terraform_tags    = local.terraform_tags.nrg-server-infra-prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
  #read_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]

  source_control = {
    repo              = local.terraform_linux_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-server-infra-prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_shared_infra_prod
}
###################
# Create Identity Core Workspace 
###################

####################
# Create DEHQ Project workspaces
####################
module "nrg_core_identity" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg_core_identity"
  terraform_version = local.terraform_version.nrg_core_identity
  terraform_tags    = local.terraform_tags.nrg_core_identity

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-core-identity"
  }

  aws_credentials = local.aws_credentials_prod
  aws_account_id  = local.aws_account_id.nrg_core_identity
}

###################
# Create sentinel workspaces
###################
module "terraform_sentinel_policy_set" {
  source = "./modules/aws-workspace"

  workspace_name    = "terraform-sentinel-policy-set"
  terraform_version = local.terraform_version.terraform_sentinel_policy_set
  terraform_tags    = local.terraform_tags.terraform_sentinel_policy_set

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]
  #read_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]

  source_control = {
    repo              = local.terraform_core_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "terraform/policy-sets"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = "000000000000"
}
###################
# Create nrg aem workspaces
###################
module "infrastructure_nrg_aem_sandbox" {
  source = "./modules/aws-workspace"

  workspace_name    = "infrastructure-nrg-aem-sandbox"
  terraform_version = local.terraform_version.nrg_aem_sandbox
  terraform_tags    = local.terraform_tags.nrg_aem_sandbox

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["business-devops"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-aem-sandbox"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = var.nrg_aem_sandbox_id
}
module "nrg_aem_sandbox" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-aem-sandbox"
  terraform_version = local.terraform_version.nrg_aem_sandbox
  terraform_tags    = local.terraform_tags.nrg_aem_sandbox

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["business-devops"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-aem-sandbox/sandbox"
  }

  aws_credentials = local.aws_credentials_dev
  aws_account_id  = var.nrg_aem_sandbox_id
}
###################
# Create nrg stage/prod workspaces
###################
module "nrg_aem_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-aem-stage"
  terraform_version = local.terraform_version.nrg_aem_stage
  terraform_tags    = local.terraform_tags.nrg_aem_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-aem/stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_stage
}

module "nrg_aem_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-aem-prod"
  terraform_version = local.terraform_version.nrg_aem_prod
  terraform_tags    = local.terraform_tags.nrg_aem_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]
  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-aem/prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_prod
}

module "nrg_mb_aem_dev" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-mb-aem-dev"
  terraform_version = local.terraform_version.infrastructure_nrg_dev
  terraform_tags    = local.terraform_tags.infrastructure_nrg_dev

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-mb-aem/dev"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_dev
}

module "nrg_mb_aem_stage" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-mb-aem-stage"
  terraform_version = local.terraform_version.infrastructure_nrg_stage
  terraform_tags    = local.terraform_tags.infrastructure_nrg_stage

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-mb-aem/stage"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_stage
}

module "nrg_mb_aem_prod" {
  source = "./modules/aws-workspace"

  workspace_name    = "nrg-mb-aem-prod"
  terraform_version = local.terraform_version.infrastructure_nrg_prod
  terraform_tags    = local.terraform_tags.infrastructure_nrg_prod

  allow_destroy_plan            = true
  execution_mode                = "remote"
  global_remote_state           = true
  speculative_enabled           = true
  structured_run_output_enabled = true
  admin_team_ids                = [tfe_team.nrg_terraform_teams["digital-writers"].id]
  read_team_ids                 = [tfe_team.nrg_terraform_teams["digital-readers"].id]

  source_control = {
    repo              = local.terraform_repo
    branch            = "master"
    oauth_token_id    = local.vcs_oath_token_id
    working_directory = "nrg-aws-automation/terraform/nrg-mb-aem/prod"
  }

  aws_credentials = local.aws_credentials
  aws_account_id  = local.aws_account_id.nrg_prod
}
