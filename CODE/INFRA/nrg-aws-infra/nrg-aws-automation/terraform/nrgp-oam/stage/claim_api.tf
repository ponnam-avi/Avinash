####################
# Claim management API
####################
resource "aws_api_gateway_rest_api" "nrg_nrgp_oam_stage_claim_api_gateway" {
  name              = "${local.common_name_prefix}-claim-api"
  description       = "Claim management API for Home Protection portals"

  endpoint_configuration {
    types            = ["REGIONAL"]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-claim-api"
      OWResourceName = "${local.resource_name_prefix}-claim-api"
    }
  )
}

####################
# CORS catch all resource for the claim management API
####################
resource "aws_api_gateway_resource" "nrg_nrgp_oam_stage_claim_api_cors_resource" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_claim_api_gateway.id
  parent_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_claim_api_gateway.root_resource_id
  path_part   = "{proxy+}"
}

####################
# CORS method for the claim management API
####################
resource "aws_api_gateway_method" "nrg_nrgp_oam_stage_claim_api_cors_method" {
  rest_api_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_claim_api_gateway.id
  resource_id   = aws_api_gateway_resource.nrg_nrgp_oam_stage_claim_api_cors_resource.id
  http_method   = "OPTIONS"
  authorization = "NONE"
}

####################
# CORS integration for the claim management API
####################
resource "aws_api_gateway_integration" "nrg_nrgp_oam_stage_claim_api_cors_integration" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_claim_api_gateway.id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_stage_claim_api_cors_resource.id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_stage_claim_api_cors_method.http_method
  type        = "MOCK"

  request_templates = {
    "application/json" = jsonencode({ statusCode = 200 })
  }
}

####################
# CORS method response for the claim management API
####################
resource "aws_api_gateway_method_response" "nrg_nrgp_oam_stage_claim_api_cors_method_response" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_claim_api_gateway.id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_stage_claim_api_cors_resource.id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_stage_claim_api_cors_method.http_method
  status_code = 200

  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = true
    "method.response.header.Access-Control-Allow-Methods" = true
    "method.response.header.Access-Control-Allow-Origin"  = true
  }
}

####################
# CORS integration response for the claim management API
####################
resource "aws_api_gateway_integration_response" "nrg_nrgp_oam_stage_claim_api_cors_integration_response" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_claim_api_gateway.id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_stage_claim_api_cors_resource.id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_stage_claim_api_cors_method.http_method
  status_code = aws_api_gateway_method_response.nrg_nrgp_oam_stage_claim_api_cors_method_response.status_code

  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'*'"
    "method.response.header.Access-Control-Allow-Methods" = "'*'"
    "method.response.header.Access-Control-Allow-Origin"  = "'*'"
  }

  response_templates = {
    "application/json" = ""
  }
}

####################
# Method settings for the claim management API
####################
resource "aws_api_gateway_method_settings" "nrg_nrgp_oam_stage_claim_api_method_settings" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_claim_api_gateway.id
  stage_name  = aws_api_gateway_stage.nrg_nrgp_oam_stage_claim_api_stage.stage_name
  method_path = "*/*"

  settings {
    metrics_enabled = true
    logging_level   = "INFO"
  }
}

####################
# Default stage for the claim management API
####################
resource "aws_api_gateway_stage" "nrg_nrgp_oam_stage_claim_api_stage" {
  deployment_id = aws_api_gateway_deployment.nrg_nrgp_oam_stage_claim_api_deployment.id
  rest_api_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_claim_api_gateway.id
  stage_name    = "api"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-claim-api-stage"
      OWResourceName = "${local.resource_name_prefix}-claim-api-stage"
    }
  )
}

####################
# Deployment for the claim management API
####################
resource "aws_api_gateway_deployment" "nrg_nrgp_oam_stage_claim_api_deployment" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_claim_api_gateway.id
  description = "Created by the Terraform run"

  depends_on = [
    aws_api_gateway_resource.nrg_nrgp_oam_stage_claim_api_cors_resource,
    aws_api_gateway_method.nrg_nrgp_oam_stage_claim_api_cors_method,
    aws_api_gateway_integration.nrg_nrgp_oam_stage_claim_api_cors_integration,
    aws_api_gateway_method_response.nrg_nrgp_oam_stage_claim_api_cors_method_response,
    aws_api_gateway_integration_response.nrg_nrgp_oam_stage_claim_api_cors_integration_response
  ]

  lifecycle {
    create_before_destroy = true
  }

  triggers = {
    redeployment = sha1(jsonencode([
      aws_api_gateway_resource.nrg_nrgp_oam_stage_claim_api_cors_resource,
      aws_api_gateway_method.nrg_nrgp_oam_stage_claim_api_cors_method,
      aws_api_gateway_integration.nrg_nrgp_oam_stage_claim_api_cors_integration,
      aws_api_gateway_method_response.nrg_nrgp_oam_stage_claim_api_cors_method_response,
      aws_api_gateway_integration_response.nrg_nrgp_oam_stage_claim_api_cors_integration_response
    ]))
  }
}

####################
# Policy for the claim management API
####################
resource "aws_api_gateway_rest_api_policy" "nrg_nrgp_oam_stage_claim_api_policy" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_claim_api_gateway.id
  policy      = data.aws_iam_policy_document.nrg_nrgp_oam_stage_claim_api_policy_document.json
}

####################
# Policy document for the claim management API
####################
data "aws_iam_policy_document" "nrg_nrgp_oam_stage_claim_api_policy_document" {
  statement {
    effect = "Allow"

    principals {
      type        = "AWS"
      identifiers = ["*"]
    }

    actions   = ["execute-api:Invoke"]
    resources = ["${aws_api_gateway_rest_api.nrg_nrgp_oam_stage_claim_api_gateway.execution_arn}/*/*/*"]
  }
}

####################
# Custom domain for the claim API
####################
resource "aws_api_gateway_domain_name" "nrg_nrgp_oam_stage_claim_api_domain" {
  regional_certificate_arn = aws_acm_certificate_validation.nrg_nrgp_oam_stage_claim_api_cert_validation.certificate_arn
  domain_name              = "${local.claim_api_domain_name}.${local.zone_prefix}.${local.root_domain}"
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-claim-api-domain"
      OWResourceName = "${local.resource_name_prefix}-claim-api-domain"
    }
  )
}

####################
# Zone record for the claim API
####################
resource "aws_route53_record" "nrg_nrgp_oam_stage_claim_api_zone" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_stage.outputs.homeprotection_stage_private_zone_id
  name    = aws_api_gateway_domain_name.nrg_nrgp_oam_stage_claim_api_domain.domain_name
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.nrg_nrgp_oam_stage_claim_api_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.nrg_nrgp_oam_stage_claim_api_domain.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# TLS certificate for the claim API
####################
resource "aws_acm_certificate" "nrg_nrgp_oam_stage_claim_api_cert" {
  domain_name       = "${local.claim_api_domain_name}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-claim-api-cert"
      OWResourceName = "${local.resource_name_prefix}-claim-api-cert"
    }
  )
}

####################
# TLS certificate validation for the claim API
####################
resource "aws_acm_certificate_validation" "nrg_nrgp_oam_stage_claim_api_cert_validation" {
  certificate_arn = aws_acm_certificate.nrg_nrgp_oam_stage_claim_api_cert.arn

  timeouts {
    create = "1m"
  }
}

####################
# Custom domain mapping for the claim API
####################
resource "aws_api_gateway_base_path_mapping" "nrg_nrgp_oam_stage_claim_api_mapping" {
  api_id      = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_claim_api_gateway.id
  stage_name  = aws_api_gateway_stage.nrg_nrgp_oam_stage_claim_api_stage.stage_name
  domain_name = aws_api_gateway_domain_name.nrg_nrgp_oam_stage_claim_api_domain.domain_name
}

####################
# Default one-time customer password for the claim API
####################
resource "aws_secretsmanager_secret" "nrg_nrgp_oam_stage_claim_api_customer_password" {
  name = "nrg-nrgp-stage/oam/hp-claim-api/customer_password"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-claim-api-customer-password"
      OWResourceName = "${local.resource_name_prefix}-claim-api-customer-password"
    }
  )
}

resource "aws_secretsmanager_secret_version" "nrg_nrgp_oam_stage_claim_api_customer_password_value" {
  secret_id     = aws_secretsmanager_secret.nrg_nrgp_oam_stage_claim_api_customer_password.id
  secret_string = var.claim_api_default_password
}
