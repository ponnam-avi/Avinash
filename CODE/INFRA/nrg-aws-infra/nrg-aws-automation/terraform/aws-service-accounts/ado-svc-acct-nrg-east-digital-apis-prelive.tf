####################
# NOTE:
#       The ADO service account has a dependency on the Digital API prelive Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################
####################
# Get Terraform State from Digital API Prelive Workspace
####################
data "terraform_remote_state" "nrg_east_digital_apis_workspace_prelive" {
  backend = "remote"          
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-east-digital-apis-prelive"
    }
  }
}

####################
# Create Project specific IAM Policy for s3 buckets (SAM, Auth Captures and Plan Documents buckets)
####################

data "aws_iam_policy_document" "nrg_east_digital_api_s3_deploy_policy_prelive" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"
  statement {
    sid     = "S3Manage"
    effect  = "Allow"
    actions = local.s3_lrw_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_east_mynrgapp_workspace_prelive.outputs.s3_sam_artifacts_id}/${data.terraform_remote_state.nrg_east_digital_apis_workspace_prelive.outputs.oe_api_sam_artifacts_folder_path}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_east_mynrgapp_workspace_prelive.outputs.s3_sam_artifacts_id}/${data.terraform_remote_state.nrg_east_digital_apis_workspace_prelive.outputs.oam_sam_artifacts_folder_path}*"
    ]
  }
}

####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "nrg_east_digital_api_custom_policy_prelive" {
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
    effect = "Allow"
    //actions = concat(local.ssm_parameterstore_read_actions, local.ssm_parameterstore_manage_actions)
    actions = ["ssm:*"]
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_east_prelive}:app/oe/*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.nrg_east_prelive}:regional/webacl/*"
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
    effect  = "Allow"
    actions = local.cloudwatch_alarm_access
    resources = [
      "arn:aws:cloudwatch:${local.aws_region}:${local.aws_account_id.nrg_east_prelive}:alarm:*"
    ]
  }
  statement {
    sid     = "Waf1"
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.nrg_east_prelive}:regional/webacl/*"
    ]
  }
    statement {
    sid     = "Waf2"
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.nrg_east_digital_apis_workspace_prelive.outputs.api_gw_waf_acl_arn
    ]
  }
  statement {
    sid     = "Waf3"
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = concat([
      for public_api_gateway_id in data.terraform_remote_state.nrg_east_digital_apis_workspace_prelive.outputs.public_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${public_api_gateway_id}/stages/api"],
      [
      for private_api_gateway_id in data.terraform_remote_state.nrg_east_digital_apis_workspace_prelive.outputs.private_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${private_api_gateway_id}/stages/api"
    ])
  }
  statement {
    sid     = "CloudWatchLogManageAccess"
    effect  = "Allow"
    actions = concat(local.cloudwatch_logs_manage_access, local.cloudwatch_logs_filters_manage_actions)
    resources = [
      "*"
    ]
  }
  statement {
    sid     = "Mixed"
    effect  = "Allow"
    actions = concat(local.cloudwatch_events_manage_actions, local.cloudwatch_logs_queries_manage_actions, local.application_autoscaling_full_access)
    resources = [
      "*"
    ]
  }
}
####################
# Setup ADO Service Account for prelive Environment
####################
resource "aws_iam_user" "azure_devops_user_nrg_east_digital_api_prelive" {
  name = "svc-azure-devops-cloud-nrg-east-digital-api-prelive"
}
module "terraform_cloud_nrg_east_digital_api_prelive_role" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"  
  providers = {
    aws = aws.nrg_east_prelive
  }
  role_name        = "svc-ado-nrg-east-digital-api-deploy-prelive"
  role_description = "Cross-account Role for Azure DevOps for NRG East Digital API prelive"
  trusted_arns         = [aws_iam_user.azure_devops_user_nrg_east_digital_api_prelive.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    custom         = data.aws_iam_policy_document.nrg_east_digital_api_custom_policy_prelive.json 
    apigateway     = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    cloudformation = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    iam_roles_read = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    iam_read       = data.aws_iam_policy_document.iam_read_base_policy.json
    lambda         = data.aws_iam_policy_document.lambda_manage_base_policy.json
    lambda_events  = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
    sns            = data.aws_iam_policy_document.sns_manage_base_policy.json
    dynamodb       = data.aws_iam_policy_document.nrg_east_digital_api_prelive_dynamodb_roles_policy.json
    s3             = data.aws_iam_policy_document.nrg_east_digital_api_s3_deploy_policy_prelive.json
    ec2            = data.aws_iam_policy_document.ec2_read_base_policy.json
    }
}
resource "aws_iam_user_policy" "ado_nrg_east_digital_api_prelive_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_nrg_east_digital_api_prelive.id
  name = "CrossAccountRoles"
  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_east_digital_api_prelive_role.role_arn}"
        ]
      }
    }
  POLICY
}
data "aws_iam_policy_document" "nrg_east_digital_api_prelive_dynamodb_roles_policy" {
  version = "2012-10-17"
  statement {
    effect = "Allow"
    actions = concat(local.dynamodb_read_actions, local.dynamodb_write_actions, local.dynamodb_manage_actions)
    resources = [
          "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east_prelive}:table/East*",
          "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east_prelive}:table/mynrgapp*"
        ]
    }
}