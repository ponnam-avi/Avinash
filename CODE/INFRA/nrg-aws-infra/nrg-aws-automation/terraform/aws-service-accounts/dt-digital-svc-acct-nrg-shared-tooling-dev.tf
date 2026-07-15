####################
# Get Terraform State from nrg-shared-tooling-digital-home-dev-dynatrace Workspace
####################
data "terraform_remote_state" "terraform_nrg_shared_tooling_digital_home_dev_dynatrace_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-shared-tooling-digital-home-dev-dynatrace"
    }
  }
}

####################
# Create IAM Policy Document for Monitored AWS Accounts ( AWS Monitoring Access )
####################
#data "aws_iam_policy_document" "dynatrace_aws_monitoring_access" {
#  statement {
#    sid     = "DynatraceMonitorAWSServices"
#    effect  = "Allow"
#    actions = local.dynatrace_aws_monitoring_actions
#    resources = [
#      "*"
#    ]
#  }
#}
#
#module "terraform_cloud_dt_svc_monitoring_role_reliant_dev" {
#  source = "./modules/cross-account-role"
#  providers = {
#    aws = aws.reliant_dev
#  }
#
#  role_name            = "svc-dt-monitor-acct-reliant-dev"
#  role_description     = "Cross-account Role for Monitoring Access on reliant-dev account"
#  max_session_duration = 43200
#
#  trusted_arns         = ["${data.terraform_remote_state.terraform_nrg_shared_tooling_digital_home_dev_dynatrace_workspace.outputs.dynatrace_activegate_monitoring_role_arn}"]
#  policy_type          = local.policy_type
#  managed_policy_names = []
#  inline_policies = {
#    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
#  }
#}


