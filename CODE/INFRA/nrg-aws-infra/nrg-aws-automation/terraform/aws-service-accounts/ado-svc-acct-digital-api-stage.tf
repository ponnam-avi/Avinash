####################
# NOTE:
#       The ADO service account has a dependency on the Digital API Dev Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from Digital API Dev Workspace
####################
data "terraform_remote_state" "nrg_digital_api_workspace_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-digital-apis-stage"
    }
  }
}

####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "digital_api_custom_policy_stage" {
  version = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.apigateway_put_access
    resources = concat([
      "arn:aws:apigateway:${local.aws_region}::/domainnames/*/basepathmappings",
      "arn:aws:apigateway:${local.aws_region}::/domainnames/*/basepathmappings/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/*/stages/api",
      "arn:aws:apigateway:${local.aws_region}::/restapis/*/resources/*/methods/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/*/resources/*/methods/*/integration"
    ])
  }

  statement {
    effect  = "Allow"
    actions = ["dynamodb:*"]
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_stage}:table/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = ["lambda:PutFunctionConcurrency","lambda:DeleteFunctionConcurrency"]
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nrg_stage}:function:ReadBatchSMSEtlLambda",
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nrg_stage}:function:BatchProcessorLambda",
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nrg_stage}:function:BatchSFStatusUpdateLambda",
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nrg_stage}:function:SMSOnlineProcessingLambda"
    ]
  }

  statement {
    effect = "Allow"
    //actions = concat(local.ssm_parameterstore_read_actions, local.ssm_parameterstore_manage_actions)
    actions = ["ssm:*"]
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_stage}:app/oe/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.nrg_stage}:regional/webacl/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.oe_api_gw_waf_acl_arn,
      data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.paybank_api_gw_waf_acl_arn
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/*/stages/api"
    ]
  }

  statement {
    actions = ["ecs:*"]
    resources = [
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.nrg_stage}:*"
    ]
  }

  statement {
    actions = local.ecs_untag_access
    resources = [
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.nrg_stage}:capacity-provider/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.nrg_stage}:container-instance/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.nrg_stage}:service/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.nrg_stage}:task/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.nrg_stage}:task-definition/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.nrg_stage}:task-set/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.cloudwatch_alarm_access
    resources = [
      "arn:aws:cloudwatch:${local.aws_region}:${local.aws_account_id.nrg_stage}:alarm:*"
    ]
  }

  statement {
    actions   = ["iam:CreateServiceLinkedRole"]
    resources = ["arn:aws:iam::${local.aws_account_id.nrg_stage}:role/aws-service-role/ecs.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_ECSService"]
  }

  statement {
    effect    = "Allow"
    actions   = ["iam:CreateServiceLinkedRole"]
    resources = ["arn:aws:iam::${local.aws_account_id.nrg_stage}:role/aws-service-role/lambda.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_LambdaConcurrency"]
  }

  statement {
    sid     = "StateMachineManage"
    effect  = "Allow"
    actions = local.state_machine_manage_actions
    resources = [
      "arn:aws:states:*:*:*"
    ]
  }

  statement {
    sid     = "Mixed"
    effect  = "Allow"
    actions = concat(local.cloudwatch_events_manage_actions, local.cloudwatch_logs_queries_manage_actions, local.application_autoscaling_full_access, local.combined_generic_access)
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "CloudWatchLogManageAccess"
    effect  = "Allow"
    actions = concat(local.cloudwatch_logs_manage_access, local.cloudwatch_logs_filters_manage_actions)
    resources = [
      "*"
    ]
  }

}

####################
# Create Project specific IAM Policy for s3 buckets (SAM, Auth Captures and Plan Documents buckets)
####################
data "aws_iam_policy_document" "digital_api_s3_deploy_policy_stage" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.s3_lrw_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.sam_bucket_digital_api_folder_path}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.sam_bucket_mobile_api_folder_path}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.sam_bucket_sms_api_folder_path}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.paybank_sam_artifacts_folder_path}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.paybank_services_sam_artifacts_folder_path}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.sam_bucket_cybersource_folder_path}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.sam_bucket_pay_cc_folder_path}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.s3_pci_payment_app_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.s3_pci_payment_static_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.s3_digital_api_auth_captures_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.s3_digital_api_plan_documents_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.s3_ops_assets_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.s3_paybank_static_assets_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.s3_pci_bank_app_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_digital_api_workspace_stage.outputs.s3_pci_card_app_bucket_id}*"
    ]
  }
}


####################
# Create autoscaling specific IAM Policy for Lambda
####################
data "aws_iam_policy_document" "nrg_digital_api_stage_lambda_autoscale_policy" {
  version = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.application_autoscaling_full_access
    resources = [
      "*"
    ]
  }

  statement {
    effect    = "Allow"
    actions   = ["iam:CreateServiceLinkedRole"]
    resources = ["arn:aws:iam::${local.aws_account_id.nrg_stage}:role/aws-service-role/lambda.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_LambdaConcurrency"]
  }
}

####################
# Setup ADO Service Account for Dev Environment
####################
resource "aws_iam_user" "azure_devops_user_digital_api_stage" {
  name = "svc-azure-devops-cloud-digital-api-stage"
}

module "terraform_cloud_digital_api_stage_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_stage
  }

  role_name        = "svc-ado-nrg-digital-api-deploy-stage"
  role_description = "Cross-account Role for Azure DevOps for Digital API Dev"

  trusted_arns         = [aws_iam_user.azure_devops_user_digital_api_stage.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    custom         = data.aws_iam_policy_document.digital_api_custom_policy_stage.json
    s3             = data.aws_iam_policy_document.digital_api_s3_deploy_policy_stage.json
    apigateway     = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    cloudformation = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    ec2            = data.aws_iam_policy_document.ec2_read_base_policy.json
    iam_roles_read = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    iam_read       = data.aws_iam_policy_document.iam_read_base_policy.json
    lambda         = data.aws_iam_policy_document.lambda_manage_base_policy.json
    lambda_events  = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
    sns            = data.aws_iam_policy_document.sns_manage_base_policy.json
    sqs            = data.aws_iam_policy_document.sqs_manage_base_policy.json
  }
}

resource "aws_iam_user_policy" "ado_digital_api_stage_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_digital_api_stage.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_digital_api_stage_role.role_arn}"
        ]
      }
    }
  POLICY
}