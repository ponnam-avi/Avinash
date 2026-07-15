# ####################
# # NOTE:
# #       The ADO service account has a dependency on the NEI SimplySmart Stage Terraform project. The AWS resources must be
# #       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
# ####################

# ####################
# # Get Terraform State from nei-simplysmart-stage Workspace
# ####################
# data "terraform_remote_state" "nei_simplysmart_workspace_stage" {
#   backend = "remote"
#   config = {
#     organization = "nrg-digital"
#     workspaces = {
#       name = "nei-simplysmart-stage"
#     }
#   }
# }

# ####################
# # Get Terraform State from infrastructure-nei-stage Workspace
# ####################
# data "terraform_remote_state" "nei_infrastructure_workspace_stage" {
#   backend = "remote"
#   config = {
#     organization = "nrg-digital"
#     workspaces = {
#       name = "infrastructure-nei-stage"
#     }
#   }
# }

# ####################
# # Create Project specific IAM Policy for s3 buckets
# ####################
# data "aws_iam_policy_document" "nrg_nei_stage_simplysmart_s3_deploy_policy" {
#   source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
#   version     = "2012-10-17"

#   statement {
#     sid     = "S3ReadObject"
#     effect  = "Allow"
#     actions = local.s3_read_object_actions
#     resources = [
#       "arn:aws:s3:::${data.terraform_remote_state.nei_infrastructure_workspace_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nei_simplysmart_workspace_stage.outputs.project_name}/*",
#       "arn:aws:s3:::${data.terraform_remote_state.nei_simplysmart_workspace_stage.outputs.s3_admin_static_assets_bucket_id}*",
#       "arn:aws:s3:::${data.terraform_remote_state.nei_simplysmart_workspace_stage.outputs.s3_www_static_assets_bucket_id}*"
#     ]
#   }

#   statement {
#     sid     = "S3WriteObject"
#     effect  = "Allow"
#     actions = local.s3_write_object_actions
#     resources = [
#       "arn:aws:s3:::${data.terraform_remote_state.nei_infrastructure_workspace_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nei_simplysmart_workspace_stage.outputs.project_name}/*",
#       "arn:aws:s3:::${data.terraform_remote_state.nei_simplysmart_workspace_stage.outputs.s3_admin_static_assets_bucket_id}*",
#       "arn:aws:s3:::${data.terraform_remote_state.nei_simplysmart_workspace_stage.outputs.s3_www_static_assets_bucket_id}*"
#     ]
#   }

#   statement {
#     sid     = "S3ListBucket"
#     effect  = "Allow"
#     actions = ["s3:ListBucket"]
#     resources = [
#       "arn:aws:s3:::${data.terraform_remote_state.nei_infrastructure_workspace_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nei_simplysmart_workspace_stage.outputs.project_name}/*",
#       "arn:aws:s3:::${data.terraform_remote_state.nei_simplysmart_workspace_stage.outputs.s3_admin_static_assets_bucket_id}*",
#       "arn:aws:s3:::${data.terraform_remote_state.nei_simplysmart_workspace_stage.outputs.s3_www_static_assets_bucket_id}*"
#     ]
#   }
# }

# ####################
# # Create Project specific IAM Policy for s3 Urjanet bucket
# ####################
# data "aws_iam_policy_document" "nrg_nei_stage_simplysmart_s3_urjanet_deploy_policy" {
#   source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
#   version     = "2012-10-17"

#   statement {
#     sid     = "S3ReadObject"
#     effect  = "Allow"
#     actions = ["s3:PutBucketNotification"]
#     resources = [
#       "arn:aws:s3:::${data.terraform_remote_state.nei_simplysmart_workspace_stage.outputs.s3_urjanet_bucket_id}*"
#     ]
#   }
# }

# #####################
# # Create Project specific IAM Policy for API Gateway
# ###################
# data "aws_iam_policy_document" "nrg_nei_stage_simplysmart_apigateway_roles_policy" {
#   version = "2012-10-17"

#   statement {
#     sid     = "APIGatewayRoles"
#     effect  = "Allow"
#     actions = ["apigateway:*"]
#     resources = [
#       "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nei_simplysmart_workspace_stage.outputs.private_api_gateway_id}",
#       "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nei_simplysmart_workspace_stage.outputs.private_api_gateway_id}/*"
#     ]
#   }
# }

# ####################
# # Create Project specific IAM Policy for Parameter Store
# ####################
# data "aws_iam_policy_document" "nrg_nei_stage_simplysmart_ssm_parameter_store_roles_policy" {
#   version = "2012-10-17"

#   statement {
#     sid     = "SSMParameterStoreReadRoles"
#     effect  = "Allow"
#     actions = local.ssm_parameterstore_read_actions
#     resources = [
#       "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nei_stage}:parameter/nrg-nei-stage/${data.terraform_remote_state.nei_simplysmart_workspace_stage.outputs.project_name}/*"
#     ]
#   }

#   statement {
#     sid     = "SSMParameterStoreManageRoles"
#     effect  = "Allow"
#     actions = local.ssm_parameterstore_manage_actions
#     resources = [
#       "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nei_stage}:parameter/nrg-nei-stage/${data.terraform_remote_state.nei_simplysmart_workspace_stage.outputs.project_name}/*"
#     ]
#   }
# }

# ####################
# # Setup ADO Service Account for Stage Environment
# ####################
# resource "aws_iam_user" "azure_devops_user_nei_stage_simplysmart" {
#   name = "svc-azure-devops-cloud-nei-simplysmart-stage"
# }

# module "terraform_cloud_nei_stage_role" {
#   source = "./modules/cross-account-role"
#   providers = {
#     aws = aws.nei_stage
#   }

#   role_name        = "svc-ado-nrg-nei-simplysmart-deploy-stage"
#   role_description = "Cross-account Role for Azure DevOps for NEI Stage Environment"

#   trusted_arns         = [aws_iam_user.azure_devops_user_nei_stage_simplysmart.arn]
#   policy_type          = local.policy_type
#   managed_policy_names = local.environment_account_managed_policies
#   inline_policies = {
#     NRG_NEI_SimplySmart_Stage_APIGateway_Deploy        = data.aws_iam_policy_document.nrg_nei_stage_simplysmart_apigateway_roles_policy.json
#     NRG_NEI_SimplySmart_Stage_Lambda_Deploy            = data.aws_iam_policy_document.lambda_manage_base_policy.json
#     NRG_NEI_SimplySmart_Stage_S3_Deploy                = data.aws_iam_policy_document.nrg_nei_stage_simplysmart_s3_deploy_policy.json
#     NRG_NEI_SimplySmart_Stage_S3_Urjanet_Deploy        = data.aws_iam_policy_document.nrg_nei_stage_simplysmart_s3_urjanet_deploy_policy.json
#     NRG_NEI_SimplySmart_Stage_SSMParameterStore_Deploy = data.aws_iam_policy_document.nrg_nei_stage_simplysmart_ssm_parameter_store_roles_policy.json
#     NRG_NEI_SimplySmart_Stage_CloudFormation_Deploy    = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
#     NRG_NEI_SimplySmart_Stage_CloudWatch_Events_Deploy = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
#     NRG_NEI_SimplySmart_Stage_ec2_Deploy               = data.aws_iam_policy_document.ec2_read_base_policy.json
#     NRG_NEI_SimplySmart_Stage_IamRoles_Read_Deploy     = data.aws_iam_policy_document.iam_roles_read_base_policy.json
#     NRG_NEI_SimplySmart_Stage_IamRoles_Attach_Deploy   = data.aws_iam_policy_document.iam_roles_attach_base_policy.json
#     NRG_NEI_SimplySmart_Stage_sns_Deploy               = data.aws_iam_policy_document.sns_manage_base_policy.json
#     NRG_NEI_SimplySmart_Stage_sqs_Deploy               = data.aws_iam_policy_document.sqs_manage_base_policy.json
#   }
# }

# resource "aws_iam_user_policy" "ado_nei_stage_simplysmart_assume_role_policy" {
#   user = aws_iam_user.azure_devops_user_nei_stage_simplysmart.id
#   name = "CrossAccountRoles"

#   policy = <<-POLICY
#     {
#       "Version": "2012-10-17",
#       "Statement": {
#         "Effect": "Allow",
#         "Action": "sts:AssumeRole",
#         "Resource": [
#           "${module.terraform_cloud_nei_stage_role.role_arn}"
#         ]
#       }
#     }
#   POLICY
# }

