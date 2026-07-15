# ####################
# # NOTE:
# #       The ADO service account has a dependency on the NEI SimplySmart Prod Terraform project. The AWS resources must be
# #       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
# ####################

# ####################
# # Get Terraform State from nei-simply-smart Workspace
# ####################
# data "terraform_remote_state" "nei_simplysmart_workspace_prod" {
#   backend = "remote"
#   config = {
#     organization = "nrg-digital"
#     workspaces = {
#       name = "nei-simplysmart-prod"
#     }
#   }
# }

# ####################
# # Get Terraform State from infrastructure-nei-prod Workspace
# ####################
# data "terraform_remote_state" "nei_infrastructure_workspace_prod" {
#   backend = "remote"
#   config = {
#     organization = "nrg-digital"
#     workspaces = {
#       name = "infrastructure-nei-prod"
#     }
#   }
# }

# ####################
# # Create Project specific IAM Policy for s3 buckets
# ####################
# data "aws_iam_policy_document" "nrg_nei_prod_simplysmart_s3_deploy_policy" {
#   source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
#   version     = "2012-10-17"

#   statement {
#     sid     = "S3ReadObject"
#     effect  = "Allow"
#     actions = local.s3_read_object_actions
#     resources = [
#       "arn:aws:s3:::${data.terraform_remote_state.nei_infrastructure_workspace_prod.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nei_simplysmart_workspace_prod.outputs.project_name}/*",
#       "arn:aws:s3:::${data.terraform_remote_state.nei_simplysmart_workspace_prod.outputs.s3_admin_static_assets_bucket_id}*",
#       "arn:aws:s3:::${data.terraform_remote_state.nei_simplysmart_workspace_prod.outputs.s3_www_static_assets_bucket_id}*"
#     ]
#   }

#   statement {
#     sid     = "S3WriteObject"
#     effect  = "Allow"
#     actions = local.s3_write_object_actions
#     resources = [
#       "arn:aws:s3:::${data.terraform_remote_state.nei_infrastructure_workspace_prod.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nei_simplysmart_workspace_prod.outputs.project_name}/*",
#       "arn:aws:s3:::${data.terraform_remote_state.nei_simplysmart_workspace_prod.outputs.s3_admin_static_assets_bucket_id}*",
#       "arn:aws:s3:::${data.terraform_remote_state.nei_simplysmart_workspace_prod.outputs.s3_www_static_assets_bucket_id}*"
#     ]
#   }

#   statement {
#     sid     = "S3ListBucket"
#     effect  = "Allow"
#     actions = ["s3:ListBucket"]
#     resources = [
#       "arn:aws:s3:::${data.terraform_remote_state.nei_infrastructure_workspace_prod.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nei_simplysmart_workspace_prod.outputs.project_name}/*",
#       "arn:aws:s3:::${data.terraform_remote_state.nei_simplysmart_workspace_prod.outputs.s3_admin_static_assets_bucket_id}*",
#       "arn:aws:s3:::${data.terraform_remote_state.nei_simplysmart_workspace_prod.outputs.s3_www_static_assets_bucket_id}*"
#     ]
#   }
# }

# ####################
# # Create Project specific IAM Policy for s3 Urjanet bucket
# ####################
# data "aws_iam_policy_document" "nrg_nei_prod_simplysmart_s3_urjanet_deploy_policy" {
#   source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
#   version     = "2012-10-17"

#   statement {
#     sid     = "S3ReadObject"
#     effect  = "Allow"
#     actions = ["s3:PutBucketNotification"]
#     resources = [
#       "arn:aws:s3:::${data.terraform_remote_state.nei_simplysmart_workspace_prod.outputs.s3_urjanet_bucket_id}*"
#     ]
#   }
# }

# #####################
# # Create Project specific IAM Policy for API Gateway
# ###################
# data "aws_iam_policy_document" "nrg_nei_prod_simplysmart_apigateway_roles_policy" {
#   version = "2012-10-17"

#   statement {
#     sid     = "APIGatewayRoles"
#     effect  = "Allow"
#     actions = ["apigateway:*"]
#     resources = [
#       "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nei_simplysmart_workspace_prod.outputs.private_api_gateway_id}",
#       "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nei_simplysmart_workspace_prod.outputs.private_api_gateway_id}/*"
#     ]
#   }
# }

# ####################
# # Create Project specific IAM Policy for Parameter Store
# ####################
# data "aws_iam_policy_document" "nrg_nei_prod_simplysmart_ssm_parameter_store_roles_policy" {
#   version = "2012-10-17"

#   statement {
#     sid     = "SSMParameterStoreReadRoles"
#     effect  = "Allow"
#     actions = local.ssm_parameterstore_read_actions
#     resources = [
#       "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nei_prod}:parameter/nrg-nei-prod/${data.terraform_remote_state.nei_simplysmart_workspace_prod.outputs.project_name}/*"
#     ]
#   }

#   statement {
#     sid     = "SSMParameterStoreManageRoles"
#     effect  = "Allow"
#     actions = local.ssm_parameterstore_manage_actions
#     resources = [
#       "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nei_prod}:parameter/nrg-nei-prod/${data.terraform_remote_state.nei_simplysmart_workspace_prod.outputs.project_name}/*"
#     ]
#   }
# }

# ####################
# # Setup ADO Service Account for Prod Environment
# ####################
# resource "aws_iam_user" "azure_devops_user_nei_prod_simplysmart" {
#   name = "svc-azure-devops-cloud-nei-simplysmart-prod"
# }

# module "terraform_cloud_nei_prod_role" {
#   source = "./modules/cross-account-role"
#   providers = {
#     aws = aws.nei_prod
#   }

#   role_name        = "svc-ado-nrg-nei-simplysmart-deploy-prod"
#   role_description = "Cross-account Role for Azure DevOps for NEI Prod Environment"

#   trusted_arns         = [aws_iam_user.azure_devops_user_nei_prod_simplysmart.arn]
#   policy_type          = local.policy_type
#   managed_policy_names = local.environment_account_managed_policies
#   inline_policies = {
#     NRG_NEI_SimplySmart_Prod_APIGateway_Deploy        = data.aws_iam_policy_document.nrg_nei_prod_simplysmart_apigateway_roles_policy.json
#     NRG_NEI_SimplySmart_Prod_Lambda_Deploy            = data.aws_iam_policy_document.lambda_manage_base_policy.json
#     NRG_NEI_SimplySmart_Prod_S3_Deploy                = data.aws_iam_policy_document.nrg_nei_prod_simplysmart_s3_deploy_policy.json
#     NRG_NEI_SimplySmart_Prod_S3_Urjanet_Deploy        = data.aws_iam_policy_document.nrg_nei_prod_simplysmart_s3_urjanet_deploy_policy.json
#     NRG_NEI_SimplySmart_Prod_SSMParameterStore_Deploy = data.aws_iam_policy_document.nrg_nei_prod_simplysmart_ssm_parameter_store_roles_policy.json
#     NRG_NEI_SimplySmart_Prod_CloudFormation_Deploy    = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
#     NRG_NEI_SimplySmart_Prod_CloudWatch_Events_Deploy = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
#     NRG_NEI_SimplySmart_Prod_ec2_Deploy               = data.aws_iam_policy_document.ec2_read_base_policy.json
#     NRG_NEI_SimplySmart_Prod_IamRoles_Read_Deploy     = data.aws_iam_policy_document.iam_roles_read_base_policy.json
#     NRG_NEI_SimplySmart_Prod_IamRoles_Attach_Deploy   = data.aws_iam_policy_document.iam_roles_attach_base_policy.json
#     NRG_NEI_SimplySmart_Prod_sns_Deploy               = data.aws_iam_policy_document.sns_manage_base_policy.json
#     NRG_NEI_SimplySmart_Prod_sqs_Deploy               = data.aws_iam_policy_document.sqs_manage_base_policy.json
#   }
# }

# resource "aws_iam_user_policy" "ado_nei_prod_simplysmart_assume_role_policy" {
#   user = aws_iam_user.azure_devops_user_nei_prod_simplysmart.id
#   name = "CrossAccountRoles"

#   policy = <<-POLICY
#     {
#       "Version": "2012-10-17",
#       "Statement": {
#         "Effect": "Allow",
#         "Action": "sts:AssumeRole",
#         "Resource": [
#           "${module.terraform_cloud_nei_prod_role.role_arn}"
#         ]
#       }
#     }
#   POLICY
# }
