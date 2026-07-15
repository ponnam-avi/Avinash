####################
# Get Terraform State from nrg-shared-tooling-digital-home-dev-dynatrace Workspace
####################
data "terraform_remote_state" "terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-shared-tooling-digital-home-prod-dynatrace"
    }
  }
}

####################
# Create IAM Policy Document for Monitored AWS Accounts ( AWS Monitoring Access )
####################
data "aws_iam_policy_document" "dynatrace_aws_monitoring_access" {
  statement {
    sid     = "DynatraceMonitorAWSServices"
    effect  = "Allow"
    actions = local.dynatrace_aws_monitoring_actions
    resources = [
      "*"
    ]
  }
}

module "terraform_cloud_dt_svc_monitoring_role_ee_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.ee_dev
  }

  role_name            = "svc-dt-monitor-acct-ee-dev"
  role_description     = "Cross-account Role for Monitoring Access on ee-dev account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_ee_stage" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.ee_stage
  }

  role_name            = "svc-dt-monitor-acct-ee-stage"
  role_description     = "Cross-account Role for Monitoring Access on ee-stage account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_ee_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.ee_prod
  }

  role_name            = "svc-dt-monitor-acct-ee-prod"
  role_description     = "Cross-account Role for Monitoring Access on ee-prod account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

# module "terraform_cloud_dt_svc_monitoring_role_nei_dev" {
#   source = "./modules/cross-account-role"
#   providers = {
#     aws = aws.nei_dev
#   }

#   role_name            = "svc-dt-monitor-acct-nei-dev"
#   role_description     = "Cross-account Role for Monitoring Access on nei-dev account"
#   max_session_duration = 43200

#   trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
#   policy_type          = local.policy_type
#   managed_policy_names = []
#   inline_policies = {
#     NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
# #   }
# }

# module "terraform_cloud_dt_svc_monitoring_role_nei_stage" {
#   source = "./modules/cross-account-role"
#   providers = {
#     aws = aws.nei_stage
#   }

#   role_name            = "svc-dt-monitor-acct-nei-stage"
#   role_description     = "Cross-account Role for Monitoring Access on nei-stage account"
#   max_session_duration = 43200

#   trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
#   policy_type          = local.policy_type
#   managed_policy_names = []
#   inline_policies = {
#     NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
#   }
# }

# module "terraform_cloud_dt_svc_monitoring_role_nei_prod" {
#   source = "./modules/cross-account-role"
#   providers = {
#     aws = aws.nei_prod
#   }

#   role_name            = "svc-dt-monitor-acct-nei-prod"
#   role_description     = "Cross-account Role for Monitoring Access on nei-prod account"
#   max_session_duration = 43200

#   trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
#   policy_type          = local.policy_type
#   managed_policy_names = []
#   inline_policies = {
#     NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
#   }
# }

module "terraform_cloud_dt_svc_monitoring_role_nrg_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_dev
  }

  role_name            = "svc-dt-monitor-acct-nrg-dev"
  role_description     = "Cross-account Role for Monitoring Access on nrg-dev account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_nrg_stage" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_stage
  }

  role_name            = "svc-dt-monitor-acct-nrg-stage"
  role_description     = "Cross-account Role for Monitoring Access on nrg-stage account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_nrg_prelive" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_prelive
  }

  role_name            = "svc-dt-monitor-acct-nrg-prelive"
  role_description     = "Cross-account Role for Monitoring Access on nrg-prelive account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_nrg_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_prod
  }

  role_name            = "svc-dt-monitor-acct-nrg-prod"
  role_description     = "Cross-account Role for Monitoring Access on nrg-prod account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_reliant_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.reliant_dev
  }

  role_name            = "svc-dt-monitor-acct-reliant-dev"
  role_description     = "Cross-account Role for Monitoring Access on reliant-dev account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_reliant_stage" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.reliant_stage
  }

  role_name            = "svc-dt-monitor-acct-reliant-stage"
  role_description     = "Cross-account Role for Monitoring Access on reliant-stage account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}


module "terraform_cloud_dt_svc_monitoring_role_reliant_prelive" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.reliant_prelive
  }

  role_name            = "svc-dt-monitor-acct-reliant-prelive"
  role_description     = "Cross-account Role for Monitoring Access on reliant-prelive account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_reliant_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.reliant_prod
  }

  role_name            = "svc-dt-monitor-acct-reliant-prod"
  role_description     = "Cross-account Role for Monitoring Access on reliant-prod account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_de_canada_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.de_canada_dev
  }

  role_name            = "svc-dt-monitor-acct-de-canada-dev"
  role_description     = "Cross-account Role for Monitoring Access on de-canada-dev account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_de_canada_stage" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.de_canada_stage
  }

  role_name            = "svc-dt-monitor-acct-de-canada-stage"
  role_description     = "Cross-account Role for Monitoring Access on de-canada-stage account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_de_canada_prelive" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.de_canada_prelive
  }

  role_name            = "svc-dt-monitor-acct-de-canada-prelive"
  role_description     = "Cross-account Role for Monitoring Access on de-canada-prelive account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_de_canada_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.de_canada_prod
  }

  role_name            = "svc-dt-monitor-acct-de-canada-prod"
  role_description     = "Cross-account Role for Monitoring Access on de-canada-prod account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_nrg_ccr_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_ccr_dev
  }

  role_name            = "svc-dt-monitor-acct-nrg-ccr-dev"
  role_description     = "Cross-account Role for Monitoring Access on nrg-ccr-dev account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_nrg_ccr_stage" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_ccr_stage
  }

  role_name            = "svc-dt-monitor-acct-nrg-ccr-stage"
  role_description     = "Cross-account Role for Monitoring Access on nrg-ccr-stage account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_nrg_ccr_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_ccr_prod
  }

  role_name            = "svc-dt-monitor-acct-nrg-ccr-prod"
  role_description     = "Cross-account Role for Monitoring Access on nrg-ccr-prod account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_nrg_shared_tooling_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_shared_tooling_dev
  }

  role_name            = "svc-dt-monitor-acct-nrg-shared-tooling-dev"
  role_description     = "Cross-account Role for Monitoring Access on nrg-shared-tooling-dev account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_nrg_shared_tooling_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_shared_tooling_prod
  }

  role_name            = "svc-dt-monitor-acct-nrg-shared-tooling-prod"
  role_description     = "Cross-account Role for Monitoring Access on nrg-shared-tooling-prod account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_gme_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.gme_dev
  }

  role_name            = "svc-dt-monitor-acct-gme-dev"
  role_description     = "Cross-account Role for Monitoring Access on gme-dev account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_gme_stage" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.gme_stage
  }

  role_name            = "svc-dt-monitor-acct-gme-stage"
  role_description     = "Cross-account Role for Monitoring Access on gme-stage account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_gme_prelive" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.gme_prelive
  }

  role_name            = "svc-dt-monitor-acct-gme-prelive"
  role_description     = "Cross-account Role for Monitoring Access on gme-prelive account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_gme_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.gme_prod
  }

  role_name            = "svc-dt-monitor-acct-gme-prod"
  role_description     = "Cross-account Role for Monitoring Access on gme-prod account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_de_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.de_dev
  }

  role_name            = "svc-dt-monitor-acct-de-dev"
  role_description     = "Cross-account Role for Monitoring Access on de-dev account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_de_stage" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.de_stage
  }

  role_name            = "svc-dt-monitor-acct-de-stage"
  role_description     = "Cross-account Role for Monitoring Access on de-stage account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_de_prelive" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.de_prelive
  }

  role_name            = "svc-dt-monitor-acct-de-prelive"
  role_description     = "Cross-account Role for Monitoring Access on de-prelive account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_de_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.de_prod
  }

  role_name            = "svc-dt-monitor-acct-de-prod"
  role_description     = "Cross-account Role for Monitoring Access on de-prod account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}


module "terraform_cloud_dt_svc_monitoring_role_nrg_east_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_east_dev
  }

  role_name            = "svc-dt-monitor-acct-nrg-east-dev"
  role_description     = "Cross-account Role for Monitoring Access on nrg-east-dev account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_nrg_east_stage" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_east_stage
  }

  role_name            = "svc-dt-monitor-acct-nrg-east-stage"
  role_description     = "Cross-account Role for Monitoring Access on nrg-east-stage account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_nrg_east_prelive" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_east_prelive
  }

  role_name            = "svc-dt-monitor-acct-nrg-east-prelive"
  role_description     = "Cross-account Role for Monitoring Access on nrg-east-prelive account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_nrg_east_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_east_prod
  }

  role_name            = "svc-dt-monitor-acct-nrg-east-prod"
  role_description     = "Cross-account Role for Monitoring Access on nrg-east-prod account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_dptx_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.dptx_dev
  }

  role_name            = "svc-dt-monitor-acct-dptx-dev"
  role_description     = "Cross-account Role for Monitoring Access on dptx-dev account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_dptx_stage" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.dptx_stage
  }

  role_name            = "svc-dt-monitor-acct-dptx-stage"
  role_description     = "Cross-account Role for Monitoring Access on dptx-stage account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_dptx_prelive" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.dptx_prelive
  }

  role_name            = "svc-dt-monitor-acct-dptx-prelive"
  role_description     = "Cross-account Role for Monitoring Access on dptx-prelive account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_dptx_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.dptx_prod
  }

  role_name            = "svc-dt-monitor-acct-dptx-prod"
  role_description     = "Cross-account Role for Monitoring Access on dptx-prod account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_homeprotection_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.homeprotection_dev
  }

  role_name            = "svc-dt-monitor-acct-homeprotection-dev"
  role_description     = "Cross-account Role for Monitoring Access on homeprotection-dev account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_homeprotection_stage" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.homeprotection_stage
  }

  role_name            = "svc-dt-monitor-acct-homeprotection-stage"
  role_description     = "Cross-account Role for Monitoring Access on homeprotection-stage account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_homeprotection_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.homeprotection_prod
  }

  role_name            = "svc-dt-monitor-acct-homeprotection-prod"
  role_description     = "Cross-account Role for Monitoring Access on homeprotection-prod account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_digital_marketing_stage" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.digital_marketing_stage
  }

  role_name            = "svc-dt-monitor-acct-nrg-digital-marketing-stage"
  role_description     = "Cross-account Role for Monitoring Access on nrg-digital-marketing-stage account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}

module "terraform_cloud_dt_svc_monitoring_role_digital_marketing_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.digital_marketing_prod
  }

  role_name            = "svc-dt-monitor-acct-nrg-digital-marketing-prod"
  role_description     = "Cross-account Role for Monitoring Access on nrg-digital-marketing-prod account"
  max_session_duration = 43200

  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_prod_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}
