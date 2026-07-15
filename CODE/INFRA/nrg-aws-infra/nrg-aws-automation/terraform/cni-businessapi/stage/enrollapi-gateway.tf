####################
# Create AWS Public API Gateway
####################
resource "aws_api_gateway_rest_api" "nrg_stage_enroll_api_gw" {
  name        = "${local.company}-${local.brand}-${local.enrollapi_project}-${local.environment}-public-api-gw"
  description = "Public API Gateway for NRG Enroll API"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.company}-${local.brand}-${local.enrollapi_project}-${local.environment}-public-api-gw"
  })
}

####################
# Create AWS Public API Gateway Custom Domain
####################
resource "aws_api_gateway_domain_name" "nrg_stage_enroll_api_gw_domain" {
  regional_certificate_arn = aws_acm_certificate.nrg_stage_enroll_api_cert.arn
  domain_name              = "${local.enrollment_api_name}.${local.account_name}.${local.root_domain}"
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.company}-${local.brand}-${local.enrollapi_project}-${local.environment}-public-api-gw"
  })
}

####################
# Create AWS Route 53 Zone Record for API Gateway Custom Domain Name
####################
resource "aws_route53_record" "nrg_stage_enroll_api_gw_domain" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.cni_stage_private_zone_id
  name    = "${local.enrollment_api_name}.${local.account_name}.${local.root_domain}"
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.nrg_stage_enroll_api_gw_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.nrg_stage_enroll_api_gw_domain.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Certificate Manager for NRG enroll API Gateway Custom Domain
####################
resource "aws_acm_certificate" "nrg_stage_enroll_api_cert" {
  domain_name       = "${local.enrollment_api_name}.${local.account_name}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(local.common_tags, {
    Name = "${local.company}-${local.brand}-${local.enrollapi_project}-${local.environment}-apigw-domain-cert"
  })

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Custom domain mapping for the Enrollment API
####################
resource "aws_api_gateway_base_path_mapping" "nrg_enrollment_api_stage_api_mapping" {
  api_id      = aws_api_gateway_rest_api.nrg_stage_enroll_api_gw.id
  stage_name  = local.stage_name
  base_path   = local.stage_name
  domain_name = aws_api_gateway_domain_name.nrg_stage_enroll_api_gw_domain.domain_name
}

####################
# Invoke Module to create NRG enroll Application Role
####################
module "enroll_lambda_execution_role_stage" {
  source = "../../modules/cross-account-role"

  role_name        = "svc-nrg-enroll-lambda-execution-role-stage"
  role_description = "NRG enroll lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com",
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies_lambda
  inline_policies = {
    NRG_enroll_Stage_APIGateway_Access     = data.aws_iam_policy_document.nrg_cni_businessapi_api_gateway_access.json
    NRG_enroll_Stage_DynamoDB_Access       = data.aws_iam_policy_document.nrg_cni_businessapi_api_dynamodb_access.json
    NRG_enroll_Stage_ParameterStore_Access = data.aws_iam_policy_document.nrg_cni_businessapi_parameter_store_access.json
    NRG_enroll_Stage_SecretsManager_Access = data.aws_iam_policy_document.nrg_cni_businessapi_secrets_manager_access.json
    NRG_enroll_Stage_Lambda_Access         = data.aws_iam_policy_document.nrg_cni_businessapi_lambda_execution_access.json
    NRG_enroll_Stage_SNS_Access            = data.aws_iam_policy_document.nrg_cni_businessapi_simplysmart_sns_access.json
    NRG_enroll_Stage_SQS_Access            = data.aws_iam_policy_document.nrg_cni_businessapi_marketplace_sqs_access.json
    NRG_enroll_Stage_S3_Access             = data.aws_iam_policy_document.nrg_cni_businessapi_s3_plan_documents_bucket_policy.json
  }
}
