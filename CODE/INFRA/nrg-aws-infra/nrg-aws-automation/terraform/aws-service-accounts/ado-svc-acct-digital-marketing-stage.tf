#####################
# NOTE:
#       The ADO service account has a dependency on the Digital Marketing Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
#####################

data "terraform_remote_state" "nrg-digital-marketing-stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-digital-marketing-stage"
    }
  }
}

data "terraform_remote_state" "infrastructure-nrg-digital-marketing-stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-digital-marketing-stage"
    }
  }
}

####################
# Project specific IAM Policies
####################

data "aws_iam_policy_document" "digital_marketing_stage_custom_policy" {
  version = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.cloudfront_rw_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.digital_marketing_stage}:distribution/*"
    ]
  }

  statement {
    sid     = "ECSManageFargate"
    effect  = "Allow"
    actions = local.ecs_manage_access
    resources = [
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.digital_marketing_stage}:*"
    ]
  }

  statement {
    sid     = "ECSUntagResources"
    effect  = "Allow"
    actions = local.ecs_untag_access
    resources = [
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.digital_marketing_stage}:capacity-provider/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.digital_marketing_stage}:container-instance/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.digital_marketing_stage}:service/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.digital_marketing_stage}:task/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.digital_marketing_stage}:task-definition/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.digital_marketing_stage}:task-set/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.combined_generic_access
    resources = ["*"]
  }

  statement {
    effect  = "Allow"
    actions = local.cloudwatch_alarm_access
    resources = [
      "arn:aws:cloudwatch:${local.aws_region}:${local.aws_account_id.digital_marketing_stage}:alarm:*"
    ]
  }

  statement {
    effect    = "Allow"
    actions   = ["iam:CreateServiceLinkedRole"]
    resources = [
      "arn:aws:iam::${local.aws_account_id.digital_marketing_stage}:role/aws-service-role/ecs.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_ECSService"
    ]
  }

  statement {
    effect  = "Allow"
    actions = [
      "lambda:GetFunctionEventInvokeConfig",
      "lambda:ListFunctionEventInvokeConfigs",
      "lambda:PutFunctionEventInvokeConfig",
      "lambda:UpdateFunctionEventInvokeConfig"
    ]
    resources = [
      "arn:aws:lambda:*:*:function:*",
      "arn:aws:lambda:*:*:layer:*"
    ]
  }
}

####################
# Create Project specific IAM Policy for s3 buckets SAM
####################

data "aws_iam_policy_document" "digital_marketing_stage_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.s3_rw_object_actions
    resources = [      
      "arn:aws:s3:::${data.terraform_remote_state.nrg-digital-marketing-stage.outputs.sam_artifacts_s3_bucket_id}*"
    ]
  }
}

####################
# Setup ADO Service Account for Stage Environment
####################

resource "aws_iam_user" "azure_devops_user_digital_marketing" {
  name = "svc-azure-devops-cloud-digital-marketing-stage"
}

module "terraform_cloud_digital_marketing_stage_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.digital_marketing_stage
  }

  role_name        = "svc-ado-nrg-digital-marketing-deploy-stage"
  role_description = "Cross-account Role for Azure DevOps for Digital Marketing "

  trusted_arns         = [aws_iam_user.azure_devops_user_digital_marketing.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    digital_marketing_custom                 = data.aws_iam_policy_document.digital_marketing_stage_custom_policy.json
    digital_marketing_s3                     = data.aws_iam_policy_document.digital_marketing_stage_s3_deploy_policy.json
    digital_marketing_cloudformation         = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    digital_marketing_cloudwatchLogs_filters = data.aws_iam_policy_document.cloudwatch_logs_filters_manage_base_policy.json
    digital_marketing_ec2                    = data.aws_iam_policy_document.ec2_read_base_policy.json
    digital_marketing_iam_roles_read         = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    digital_marketing_iam_read               = data.aws_iam_policy_document.iam_read_base_policy.json
    digital_marketing_lambda                 = data.aws_iam_policy_document.lambda_manage_base_policy.json
    digital_marketing_lambda_events          = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
  }
}

resource "aws_iam_user_policy" "ado_digital_marketing_stage_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_digital_marketing.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_digital_marketing_stage_role.role_arn}"
        ]
      }
    }
  POLICY
}
