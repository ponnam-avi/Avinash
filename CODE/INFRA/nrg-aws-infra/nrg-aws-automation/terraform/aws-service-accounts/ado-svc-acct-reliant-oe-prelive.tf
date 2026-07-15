####################
# NOTE:
#       The ADO service account has a dependency on the Reliant OE Prelive Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from reliant-online-enrollment Workspace
####################
data "terraform_remote_state" "reliant_oe_workspace_prelive" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "reliant-online-enrollment-prelive"
    }
  }
}

####################
# Get Terraform State from infrastructure-reliant-dev Workspace
####################
data "terraform_remote_state" "reliant_prelive_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-reliant-prelive"
    }
  }
}

####################
# Create Project specific IAM Policy for API Gateway
####################
data "aws_iam_policy_document" "nrg_reliant_prelive_oe_api_gateway_basepath_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayBasePathMappings"
    effect  = "Allow"
    actions = local.apigateway_manage_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${data.terraform_remote_state.reliant_oe_workspace_prelive.outputs.public_api_gateway_custom_domain}/basepathmappings",
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${data.terraform_remote_state.reliant_oe_workspace_prelive.outputs.public_api_gateway_custom_domain}/basepathmappings/*"
    ]
  }
}

####################
# Create Project specific IAM Policy for Setting WAFACL on API Gateway
####################
data "aws_iam_policy_document" "nrg_reliant_prelive_oe_waf_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListWebACLs"
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.reliant_prelive}:regional/webacl/*"
    ]
  }

  statement {
    sid     = "ManageWAFWebACL"
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.reliant_oe_workspace_prelive.outputs.waf_acl_arn
    ]
  }

  statement {
    sid     = "ManageAPIGatewayWebACL"
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.reliant_oe_workspace_prelive.outputs.public_api_gateway_id}/stages/api"
    ]
  }
}


####################
# Create Project specific IAM Policy for s3 buckets (SAM, www and admin buckets)
####################
data "aws_iam_policy_document" "nrg_reliant_prelive_oe_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid     = "S3ReadObject"
    effect  = "Allow"
    actions = local.s3_read_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.reliant_oe_workspace_prelive.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.reliant_oe_workspace_prelive.outputs.s3_www_static_assets_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.reliant_oe_workspace_prelive.outputs.s3_www_shop_static_assets_bucket_id}*"
    ]
  }

  statement {
    sid     = "S3WriteObject"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.reliant_oe_workspace_prelive.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.reliant_oe_workspace_prelive.outputs.s3_www_static_assets_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.reliant_oe_workspace_prelive.outputs.s3_www_shop_static_assets_bucket_id}*"
    ]
  }

  statement {
    sid     = "S3ListBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.reliant_oe_workspace_prelive.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.reliant_oe_workspace_prelive.outputs.s3_www_static_assets_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.reliant_oe_workspace_prelive.outputs.s3_www_shop_static_assets_bucket_id}*"
    ]
  }
}

####################
# Create Project specific IAM Policy for Dynamodb 
####################
data "aws_iam_policy_document" "nrg_reliant_prelive_oe_dynamodb_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBReadRoles"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_prelive}:table/Enrollment*"
    ]
  }

  statement {
    sid     = "DynamoDBWriteRoles"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_prelive}:table/Enrollment*"
    ]
  }

  statement {
    sid     = "DynamoDBManageRoles"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_prelive}:table/Enrollment*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_reliant_prelive_oe_ssm_parameter_store_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SSMParameterStoreReadRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.reliant_prelive}:parameter/nrg-reliant-prelive/oe/*"
    ]
  }

  statement {
    sid     = "SSMParameterStoreManageRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_manage_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.reliant_prelive}:parameter/nrg-reliant-prelive/oe/*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_reliant_prelive_oe_cloudfront_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "CloudFrontReadRoles"
    effect  = "Allow"
    actions = local.cloudfront_read_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.reliant_prelive}:distribution/*"
    ]
  }

  statement {
    sid     = "CloudFrontWriteRoles"
    effect  = "Allow"
    actions = local.cloudfront_write_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.reliant_prelive}:distribution/*"
    ]
  }
}

####################
# Create autoscaling specific IAM Policy for Lambda
####################
data "aws_iam_policy_document" "nrg_reliant_prelive_oe_lambda_autoscale_policy" {
  version = "2012-10-17"

  statement {
    sid     = "AutoScalelambdafunctions"
    effect  = "Allow"
    actions = local.application_autoscaling_full_access
    resources = [
      "*"
    ]
  }

  statement {
    sid       = "AutoScaleServiceLinkedRole"
    effect    = "Allow"
    actions   = ["iam:CreateServiceLinkedRole"]
    resources = ["arn:aws:iam::${local.aws_account_id.reliant_prelive}:role/aws-service-role/lambda.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_LambdaConcurrency"]
  }
}

####################
# Setup ADO Service Account for Prelive Environment
####################
resource "aws_iam_user" "azure_devops_user_reliant_prelive_oe" {
  name = "svc-azure-devops-cloud-reliant-oe-prelive"
}

module "terraform_cloud_reliant_prelive_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.reliant_prelive
  }

  role_name        = "svc-ado-nrg-reliant-oe-deploy-prelive"
  role_description = "Cross-account Role for Azure DevOps for Reliant Prelive"

  trusted_arns         = [aws_iam_user.azure_devops_user_reliant_prelive_oe.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_Reliant_OE_Prelive_DynamoDB_Deploy               = data.aws_iam_policy_document.nrg_reliant_prelive_oe_dynamodb_roles_policy.json
    NRG_Reliant_OE_Prelive_S3_Deploy                     = data.aws_iam_policy_document.nrg_reliant_prelive_oe_s3_deploy_policy.json
    NRG_Reliant_OE_Prelive_SSMParameterStore_Deploy      = data.aws_iam_policy_document.nrg_reliant_prelive_oe_ssm_parameter_store_roles_policy.json
    NRG_Reliant_OE_Prelive_WAF_Deploy                    = data.aws_iam_policy_document.nrg_reliant_prelive_oe_waf_deploy_policy.json
    NRG_Reliant_OE_Prelive_APIGateway_Deploy             = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    NRG_Reliant_OE_Prelive_APIGateway_basepath_Deploy    = data.aws_iam_policy_document.nrg_reliant_prelive_oe_api_gateway_basepath_deploy_policy.json
    NRG_Reliant_OE_Prelive_CloudFront_Deploy             = data.aws_iam_policy_document.nrg_reliant_prelive_oe_cloudfront_roles_policy.json
    NRG_Reliant_OE_Prelive_CloudFormation_Deploy         = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    NRG_Reliant_OE_Prelive_CloudWatch_Alarms_Deploy      = data.aws_iam_policy_document.cloudwatch_alarms_manage_base_policy.json
    NRG_Reliant_OE_Prelive_CloudWatch_Events_Deploy      = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
    NRG_Reliant_OE_Prelive_CloudWatchQueries_Deploy      = data.aws_iam_policy_document.cloudwatch_queries_manage_base_policy.json
    NRG_Reliant_OE_Prelive_CloudWatchLogs_Filters_Deploy = data.aws_iam_policy_document.cloudwatch_logs_filters_manage_base_policy.json
    NRG_Reliant_OE_Prelive_ec2_Deploy                    = data.aws_iam_policy_document.ec2_read_base_policy.json
    NRG_Reliant_OE_Prelive_IamRoles_Read_Deploy          = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    NRG_Reliant_OE_Prelive_Lambda_Deploy                 = data.aws_iam_policy_document.lambda_manage_base_policy.json
    NRG_Reliant_OE_Prelive_Lambda_Events_Deploy          = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
    NRG_Reliant_OE_Prelive_SNS_Deploy                    = data.aws_iam_policy_document.sns_manage_base_policy.json
    NRG_Reliant_OE_Prelive_SQS_Deploy                    = data.aws_iam_policy_document.sqs_manage_base_policy.json
    NRG_Reliant_OE_Prelive_Lambda_AutoScale_Deploy       = data.aws_iam_policy_document.nrg_reliant_prelive_oe_lambda_autoscale_policy.json
  }
}

resource "aws_iam_user_policy" "ado_reliant_prelive_oe_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_reliant_prelive_oe.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_reliant_prelive_role.role_arn}"
        ]
      }
    }
  POLICY
}
