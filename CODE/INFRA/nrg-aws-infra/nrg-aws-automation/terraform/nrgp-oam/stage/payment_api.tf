####################
# Payment management API
####################
resource "aws_api_gateway_rest_api" "nrg_nrgp_oam_stage_payment_api_gateway" {
  name              = "${local.common_name_prefix}-payment-api"
  description       = "Payment management API for Home Protection portals"

  endpoint_configuration {
    types            = ["REGIONAL"]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-payment-api"
      OWResourceName = "${local.resource_name_prefix}-payment-api"
    }
  )
}

####################
# CORS catch all resource for the payment management API
####################
resource "aws_api_gateway_resource" "nrg_nrgp_oam_stage_payment_api_cors_resource" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_payment_api_gateway.id
  parent_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_payment_api_gateway.root_resource_id
  path_part   = "{proxy+}"
}

####################
# CORS method for the payment management API
####################
resource "aws_api_gateway_method" "nrg_nrgp_oam_stage_payment_api_cors_method" {
  rest_api_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_payment_api_gateway.id
  resource_id   = aws_api_gateway_resource.nrg_nrgp_oam_stage_payment_api_cors_resource.id
  http_method   = "OPTIONS"
  authorization = "NONE"
}

####################
# CORS integration for the payment management API
####################
resource "aws_api_gateway_integration" "nrg_nrgp_oam_stage_payment_api_cors_integration" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_payment_api_gateway.id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_stage_payment_api_cors_resource.id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_stage_payment_api_cors_method.http_method
  type        = "MOCK"

  request_templates = {
    "application/json" = jsonencode({ statusCode = 200 })
  }
}

####################
# CORS method response for the payment management API
####################
resource "aws_api_gateway_method_response" "nrg_nrgp_oam_stage_payment_api_cors_method_response" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_payment_api_gateway.id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_stage_payment_api_cors_resource.id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_stage_payment_api_cors_method.http_method
  status_code = 200

  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = true
    "method.response.header.Access-Control-Allow-Methods" = true
    "method.response.header.Access-Control-Allow-Origin"  = true
  }
}

####################
# CORS integration response for the payment management API
####################
resource "aws_api_gateway_integration_response" "nrg_nrgp_oam_stage_payment_api_cors_integration_response" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_payment_api_gateway.id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_stage_payment_api_cors_resource.id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_stage_payment_api_cors_method.http_method
  status_code = aws_api_gateway_method_response.nrg_nrgp_oam_stage_payment_api_cors_method_response.status_code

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
# Method settings for the payment management API
####################
resource "aws_api_gateway_method_settings" "nrg_nrgp_oam_stage_payment_api_method_settings" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_payment_api_gateway.id
  stage_name  = aws_api_gateway_stage.nrg_nrgp_oam_stage_payment_api_stage.stage_name
  method_path = "*/*"

  settings {
    metrics_enabled = true
    logging_level   = "INFO"
  }
}

####################
# Default stage for the payment management API
####################
resource "aws_api_gateway_stage" "nrg_nrgp_oam_stage_payment_api_stage" {
  deployment_id = aws_api_gateway_deployment.nrg_nrgp_oam_stage_payment_api_deployment.id
  rest_api_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_payment_api_gateway.id
  stage_name    = "api"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-payment-api-stage"
      OWResourceName = "${local.resource_name_prefix}-payment-api-stage"
    }
  )
}

####################
# Deployment for the payment management API
####################
resource "aws_api_gateway_deployment" "nrg_nrgp_oam_stage_payment_api_deployment" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_payment_api_gateway.id
  description = "Created by the Terraform run"

  depends_on = [
    aws_api_gateway_resource.nrg_nrgp_oam_stage_payment_api_cors_resource,
    aws_api_gateway_method.nrg_nrgp_oam_stage_payment_api_cors_method,
    aws_api_gateway_integration.nrg_nrgp_oam_stage_payment_api_cors_integration,
    aws_api_gateway_method_response.nrg_nrgp_oam_stage_payment_api_cors_method_response,
    aws_api_gateway_integration_response.nrg_nrgp_oam_stage_payment_api_cors_integration_response
  ]

  lifecycle {
    create_before_destroy = true
  }

  triggers = {
    redeployment = sha1(jsonencode([
      aws_api_gateway_resource.nrg_nrgp_oam_stage_payment_api_cors_resource,
      aws_api_gateway_method.nrg_nrgp_oam_stage_payment_api_cors_method,
      aws_api_gateway_integration.nrg_nrgp_oam_stage_payment_api_cors_integration,
      aws_api_gateway_method_response.nrg_nrgp_oam_stage_payment_api_cors_method_response,
      aws_api_gateway_integration_response.nrg_nrgp_oam_stage_payment_api_cors_integration_response
    ]))
  }
}

####################
# Policy for the payment management API
####################
resource "aws_api_gateway_rest_api_policy" "nrg_nrgp_oam_stage_payment_api_policy" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_payment_api_gateway.id
  policy      = data.aws_iam_policy_document.nrg_nrgp_oam_stage_payment_api_policy_document.json
}

####################
# Policy document for the payment management API
####################
data "aws_iam_policy_document" "nrg_nrgp_oam_stage_payment_api_policy_document" {
  statement {
    effect = "Allow"

    principals {
      type        = "AWS"
      identifiers = ["*"]
    }

    actions   = ["execute-api:Invoke"]
    resources = ["${aws_api_gateway_rest_api.nrg_nrgp_oam_stage_payment_api_gateway.execution_arn}/*/*/*"]
  }
}

####################
# Custom domain for the payment API
####################
resource "aws_api_gateway_domain_name" "nrg_nrgp_oam_stage_payment_api_domain" {
  regional_certificate_arn = aws_acm_certificate_validation.nrg_nrgp_oam_stage_payment_api_cert_validation.certificate_arn
  domain_name              = "${local.payment_api_domain_name}.${local.zone_prefix}.${local.root_domain}"
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-payment-api-domain"
      OWResourceName = "${local.resource_name_prefix}-payment-api-domain"
    }
  )
}

####################
# Zone record for the payment API
####################
resource "aws_route53_record" "nrg_nrgp_oam_stage_payment_api_zone" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_stage.outputs.homeprotection_stage_private_zone_id
  name    = aws_api_gateway_domain_name.nrg_nrgp_oam_stage_payment_api_domain.domain_name
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.nrg_nrgp_oam_stage_payment_api_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.nrg_nrgp_oam_stage_payment_api_domain.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# TLS certificate for the payment API
####################
resource "aws_acm_certificate" "nrg_nrgp_oam_stage_payment_api_cert" {
  domain_name       = "${local.payment_api_domain_name}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-payment-api-cert"
      OWResourceName = "${local.resource_name_prefix}-payment-api-cert"
    }
  )
}

####################
# TLS certificate validation for the payment API
####################
resource "aws_acm_certificate_validation" "nrg_nrgp_oam_stage_payment_api_cert_validation" {
  certificate_arn = aws_acm_certificate.nrg_nrgp_oam_stage_payment_api_cert.arn

  timeouts {
    create = "1m"
  }
}

####################
# Custom domain mapping for the payment API
####################
resource "aws_api_gateway_base_path_mapping" "nrg_nrgp_oam_stage_payment_api_mapping" {
  api_id      = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_payment_api_gateway.id
  stage_name  = aws_api_gateway_stage.nrg_nrgp_oam_stage_payment_api_stage.stage_name
  domain_name = aws_api_gateway_domain_name.nrg_nrgp_oam_stage_payment_api_domain.domain_name
}
