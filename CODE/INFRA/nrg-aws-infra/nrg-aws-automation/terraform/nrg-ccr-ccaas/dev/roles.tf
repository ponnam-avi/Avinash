####################
# Invoke Module to create PCI 4.0 ECS Execution Role
####################
module "nrg_pci_svc_ecs_task_execution_role" {
  source           = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  role_name        = "${local.company}-${local.brand}-${local.project}-ecs-task-execution-role-${local.environment}"
  role_description = "NRG PCI 4.0 Services ECS Task execution Role"

  trusted_arns = [
    "ecs-tasks.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonECSTaskExecutionRolePolicy"]
  inline_policies = {
    NRG_Digital_API_ParameterStore_Access = data.aws_iam_policy_document.nrg_ccr_parameter_store_access.json
    NRG_Digital_API_SecretsManager_Access = data.aws_iam_policy_document.nrg_ccr_secrets_manager_access.json
  }
}

####################
# Create IAM Policy Document for NRG paybank Dev Ops Bucket to allow access from lambda_at_edge_execution_role  
####################

module "lambda_at_edge_execution_role_dev" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"

  role_name        = "svc-${local.company}-${local.brand}-lambda-at-edge-execution-role-${local.environment}"
  role_description = "NRG Remittance Lambda@Edge Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]

  policy_type = local.policy_type
  inline_policies = {
    LAE_CloudWatch_Logs_Access        = data.aws_iam_policy_document.lae_cloudwatch_logs_access_policy_doc.json
    LAE_S3_Access                     = data.aws_iam_policy_document.lae_s3_access_policy_doc.json
    LAE_API_GW_Access                 = data.aws_iam_policy_document.nrg_ccr_ccaas_api_gateway_access.json
  }
}