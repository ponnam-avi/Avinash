# ####################
# # NOTE:
# #       The ADO service account has a dependency on the NRG Datalake Data Marketplace POC Project Terraform project. The AWS resources must be
# #       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
# ####################

# ####################
# # Get Terraform State from NRG WeeklySummaryEmail Dev Workspace
# ####################
# data "terraform_remote_state" "nrg_datalake_data_mktpl_poc_workspace_sandbox" {
#   backend = "remote"
#   config = {
#     organization = "nrg-digital"
#     workspaces = {
#       name = "nrg-datalake-data-marketplace-poc"
#     }
#   }
# }

# ####################
# # Get Terraform State from infrastructure-nrg-dev Workspace
# ####################
# data "terraform_remote_state" "nrg_datalake_sandbox_infrastructure_workspace" {
#   backend = "remote"
#   config = {
#     organization = "nrg-digital"
#     workspaces = {
#       name = "infrastructure-nrg-datalake-sandbox"
#     }
#   }
# }

# ####################
# # Create Project specific IAM Policy for API Gateway
# ####################
# data "aws_iam_policy_document" "nrg_datalake_data_mktpl_poc_api_gateway_deploy_policy" {
#   version = "2012-10-17"

#   statement {
#     sid     = "APIGatewayBasePathMappings"
#     effect  = "Allow"
#     actions = local.apigateway_manage_actions
#     resources = [
#       "arn:aws:apigateway:${local.aws_region}::/domainnames/${data.terraform_remote_state.nrg_datalake_data_mktpl_poc_workspace_sandbox.outputs.public_api_gateway_custom_domain}/basepathmappings"
#     ]
#   }
# }


# ####################
# # Create Project specific IAM Policy for s3 buckets (SAM & www buckets)
# ####################
# data "aws_iam_policy_document" "nrg_datalake_data_mktpl_poc_s3_deploy_policy" {
#   source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
#   version     = "2012-10-17"

#   statement {
#     sid     = "S3ReadObject"
#     effect  = "Allow"
#     actions = local.s3_read_object_actions
#     resources = [
#       "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_sandbox_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_datalake_data_mktpl_poc_workspace_sandbox.outputs.project_name}/*",
#       "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_data_mktpl_poc_workspace_sandbox.outputs.s3_www_static_assets_bucket_id}/*"
#     ]
#   }

#   statement {
#     sid     = "S3WriteObject"
#     effect  = "Allow"
#     actions = local.s3_write_object_actions
#     resources = [
#       "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_sandbox_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_datalake_data_mktpl_poc_workspace_sandbox.outputs.project_name}/*",
#       "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_data_mktpl_poc_workspace_sandbox.outputs.s3_www_static_assets_bucket_id}/*"
#     ]
#   }

#   statement {
#     sid     = "S3ListBucket"
#     effect  = "Allow"
#     actions = ["s3:ListBucket"]
#     resources = [
#       "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_sandbox_infrastructure_workspace.outputs.s3_sam_bucket_id}",
#       "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_data_mktpl_poc_workspace_sandbox.outputs.s3_www_static_assets_bucket_id}"
#     ]
#   }
# }

# ####################
# # Create Project specific IAM Policy for Setting WAFACL on API Gateway
# ####################
# data "aws_iam_policy_document" "nrg_datalake_data_mktpl_poc_waf_deploy_policy" {
#   version = "2012-10-17"

#   statement {
#     sid     = "ListWebACLs"
#     effect  = "Allow"
#     actions = local.waf_webacl_list_actions
#     resources = [
#       "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.nrg_datalake_sandbox}:regional/webacl/*"
#     ]
#   }

#   statement {
#     sid     = "ManageWAFWebACL"
#     effect  = "Allow"
#     actions = local.waf_webacl_manage_actions
#     resources = [
#       data.terraform_remote_state.nrg_datalake_data_mktpl_poc_workspace_sandbox.outputs.waf_acl_arn_regional
#     ]
#   }

#   statement {
#     sid     = "ManageAPIGatewayWebACL"
#     effect  = "Allow"
#     actions = local.apigateway_manage_webacl_actions
#     resources = [
#       "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrg_datalake_data_mktpl_poc_workspace_sandbox.outputs.public_api_gateway_id}/stages/api"
#     ]
#   }
# }

# ####################
# # Setup ADO Service Account for NRG Dev Retail Choice Environment
# ####################
# resource "aws_iam_user" "azure_devops_user_nrg_datalake_sandbox_data_mktpl_poc" {
#   name = "svc-azure-devops-cloud-nrg-data-mktpl-poc-sandbox"
# }

# module "terraform_cloud_nrg_datalake_sandbox_data_mktpl_poc_role" {
#   source = "./modules/cross-account-role"
#   providers = {
#     aws = aws.nrg_datalake_sandbox
#   }

#   role_name        = "svc-ado-nrg-datalake-data-mktpl-poc-deploy-sandbox"
#   role_description = "Cross-account Role for Azure DevOps for NRG Datalake Data Marketplace POC"

#   trusted_arns         = [aws_iam_user.azure_devops_user_nrg_datalake_sandbox_data_mktpl_poc.arn]
#   policy_type          = local.policy_type
#   managed_policy_names = local.environment_account_managed_policies
#   inline_policies = {
#     NRG_Datalake_Data_MktPl_POC_Sandbox_APIGateway_Deploy = data.aws_iam_policy_document.nrg_datalake_data_mktpl_poc_api_gateway_deploy_policy.json
#     NRG_Datalake_Data_MktPl_POC__S3_Deploy                = data.aws_iam_policy_document.nrg_datalake_data_mktpl_poc_s3_deploy_policy.json
#     NRG_Datalake_Data_MktPl_POC__WAF_Deploy               = data.aws_iam_policy_document.nrg_datalake_data_mktpl_poc_waf_deploy_policy.json
#     NRG_Datalake_Data_MktPl_POC__CloudFormation_Deploy    = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
#     NRG_Datalake_Data_MktPl_POC__CloudWatch_Events_Deploy = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
#     NRG_Datalake_Data_MktPl_POC__ec2_Deploy               = data.aws_iam_policy_document.ec2_read_base_policy.json
#     NRG_Datalake_Data_MktPl_POC__IamRoles_Read_Deploy     = data.aws_iam_policy_document.iam_roles_read_base_policy.json
#     NRG_Datalake_Data_MktPl_POC__Lambda_Deploy            = data.aws_iam_policy_document.lambda_manage_base_policy.json
#   }
# }

# resource "aws_iam_user_policy" "ado_nrg_datalake_sandbox_data_mktpl_poc_assume_role_policy" {
#   user = aws_iam_user.azure_devops_user_nrg_datalake_sandbox_data_mktpl_poc.id
#   name = "CrossAccountRoles"

#   policy = <<-POLICY
#     {
#       "Version": "2012-10-17",
#       "Statement": {
#         "Effect": "Allow",
#         "Action": "sts:AssumeRole",
#         "Resource": [
#           "${module.terraform_cloud_nrg_datalake_sandbox_data_mktpl_poc_role.role_arn}"
#         ]
#       }
#     }
#   POLICY
# }
