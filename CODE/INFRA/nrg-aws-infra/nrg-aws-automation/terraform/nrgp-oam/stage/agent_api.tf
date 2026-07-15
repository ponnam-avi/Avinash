####################
# User management (agent) API
####################
resource "aws_api_gateway_rest_api" "nrg_nrgp_oam_stage_agent_api_gateway" {
  name              = "${local.common_name_prefix}-agent-api"
  description       = "User management API for Home Protection portals"
  put_rest_api_mode = "merge"

  endpoint_configuration {
    types            = ["REGIONAL"]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agent-api"
      OWResourceName = "${local.resource_name_prefix}-agent-api"
    }
  )
}

####################
# CORS catch all resource for the user management (agent) API
####################
resource "aws_api_gateway_resource" "nrg_nrgp_oam_stage_agent_api_cors_resource" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_agent_api_gateway.id
  parent_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_agent_api_gateway.root_resource_id
  path_part   = "{proxy+}"
}

####################
# CORS method for the user management (agent) API
####################
resource "aws_api_gateway_method" "nrg_nrgp_oam_stage_agent_api_cors_method" {
  rest_api_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_agent_api_gateway.id
  resource_id   = aws_api_gateway_resource.nrg_nrgp_oam_stage_agent_api_cors_resource.id
  http_method   = "OPTIONS"
  authorization = "NONE"
}

####################
# CORS integration for the user management (agent) API
####################
resource "aws_api_gateway_integration" "nrg_nrgp_oam_stage_agent_api_cors_integration" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_agent_api_gateway.id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_stage_agent_api_cors_resource.id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_stage_agent_api_cors_method.http_method
  type        = "MOCK"

  request_templates = {
    "application/json" = jsonencode({ statusCode = 200 })
  }
}

####################
# CORS method response for the user management (agent) API
####################
resource "aws_api_gateway_method_response" "nrg_nrgp_oam_stage_agent_api_cors_method_response" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_agent_api_gateway.id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_stage_agent_api_cors_resource.id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_stage_agent_api_cors_method.http_method
  status_code = 200

  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = true
    "method.response.header.Access-Control-Allow-Methods" = true
    "method.response.header.Access-Control-Allow-Origin"  = true
  }
}

####################
# CORS integration response for the user management (agent) API
####################
resource "aws_api_gateway_integration_response" "nrg_nrgp_oam_stage_agent_api_cors_integration_response" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_agent_api_gateway.id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_stage_agent_api_cors_resource.id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_stage_agent_api_cors_method.http_method
  status_code = aws_api_gateway_method_response.nrg_nrgp_oam_stage_agent_api_cors_method_response.status_code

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
# Method settings for the user management (agent) API
####################
resource "aws_api_gateway_method_settings" "nrg_nrgp_oam_stage_agent_api_method_settings" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_agent_api_gateway.id
  stage_name  = aws_api_gateway_stage.nrg_nrgp_oam_stage_agent_api_stage.stage_name
  method_path = "*/*"

  settings {
    metrics_enabled = true
    logging_level   = "INFO"
  }
}

####################
# Default stage for the user management (agent) API
####################
resource "aws_api_gateway_stage" "nrg_nrgp_oam_stage_agent_api_stage" {
  deployment_id = aws_api_gateway_deployment.nrg_nrgp_oam_stage_agent_api_deployment.id
  rest_api_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_agent_api_gateway.id
  stage_name    = "api"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agent-api-stage"
      OWResourceName = "${local.resource_name_prefix}-agent-api-stage"
    }
  )
}

####################
# Deployment for the user management (agent) API
####################
resource "aws_api_gateway_deployment" "nrg_nrgp_oam_stage_agent_api_deployment" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_agent_api_gateway.id
  description = "Created by the Terraform run"

  depends_on = [
    aws_api_gateway_resource.nrg_nrgp_oam_stage_agent_api_cors_resource,
    aws_api_gateway_method.nrg_nrgp_oam_stage_agent_api_cors_method,
    aws_api_gateway_integration.nrg_nrgp_oam_stage_agent_api_cors_integration,
    aws_api_gateway_method_response.nrg_nrgp_oam_stage_agent_api_cors_method_response,
    aws_api_gateway_integration_response.nrg_nrgp_oam_stage_agent_api_cors_integration_response
  ]

  lifecycle {
    create_before_destroy = true
  }

  triggers = {
    redeployment = sha1(jsonencode([
      aws_api_gateway_resource.nrg_nrgp_oam_stage_agent_api_cors_resource,
      aws_api_gateway_method.nrg_nrgp_oam_stage_agent_api_cors_method,
      aws_api_gateway_integration.nrg_nrgp_oam_stage_agent_api_cors_integration,
      aws_api_gateway_method_response.nrg_nrgp_oam_stage_agent_api_cors_method_response,
      aws_api_gateway_integration_response.nrg_nrgp_oam_stage_agent_api_cors_integration_response
    ]))
  }
}

####################
# Policy for the user management (agent) API
####################
resource "aws_api_gateway_rest_api_policy" "nrg_nrgp_oam_stage_agent_api_policy" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_agent_api_gateway.id
  policy      = data.aws_iam_policy_document.nrg_nrgp_oam_stage_agent_api_policy_document.json
}

####################
# Policy document for the user management (agent) API
####################
data "aws_iam_policy_document" "nrg_nrgp_oam_stage_agent_api_policy_document" {
  statement {
    effect = "Allow"

    principals {
      type        = "AWS"
      identifiers = ["*"]
    }

    actions   = ["execute-api:Invoke"]
    resources = ["${aws_api_gateway_rest_api.nrg_nrgp_oam_stage_agent_api_gateway.execution_arn}/*/*/*"]
  }
}

####################
# Custom domain for the user management (agent) API
####################
resource "aws_api_gateway_domain_name" "nrg_nrgp_oam_stage_agent_api_domain" {
  regional_certificate_arn = aws_acm_certificate_validation.nrg_nrgp_oam_stage_agent_api_cert_validation.certificate_arn
  domain_name              = "${local.agent_api_domain_name}.${local.zone_prefix}.${local.root_domain}"
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agent-api-domain"
      OWResourceName = "${local.resource_name_prefix}-agent-api-domain"
    }
  )
}

####################
# Zone record for the user management (agent) API
####################
resource "aws_route53_record" "nrg_nrgp_oam_stage_agent_api_zone" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_stage.outputs.homeprotection_stage_private_zone_id
  name    = aws_api_gateway_domain_name.nrg_nrgp_oam_stage_agent_api_domain.domain_name
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.nrg_nrgp_oam_stage_agent_api_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.nrg_nrgp_oam_stage_agent_api_domain.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# TLS certificate for the user management (agent) API
####################
resource "aws_acm_certificate" "nrg_nrgp_oam_stage_agent_api_cert" {
  domain_name       = "${local.agent_api_domain_name}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agent-api-cert"
      OWResourceName = "${local.resource_name_prefix}-agent-api-cert"
    }
  )
}

####################
# TLS certificate validation for the user management (agent) API
####################
resource "aws_acm_certificate_validation" "nrg_nrgp_oam_stage_agent_api_cert_validation" {
  certificate_arn = aws_acm_certificate.nrg_nrgp_oam_stage_agent_api_cert.arn

  timeouts {
    create = "1m"
  }
}

####################
# Custom domain mapping for the user management (agent) API
####################
resource "aws_api_gateway_base_path_mapping" "nrg_nrgp_oam_stage_agent_api_mapping" {
  api_id      = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_agent_api_gateway.id
  stage_name  = aws_api_gateway_stage.nrg_nrgp_oam_stage_agent_api_stage.stage_name
  domain_name = aws_api_gateway_domain_name.nrg_nrgp_oam_stage_agent_api_domain.domain_name
}

####################
# API key for the user management (agent) API
####################
resource "aws_api_gateway_api_key" "nrg_nrgp_oam_stage_agent_api_key" {
  name     = "${local.common_name_prefix}-agent-api-key"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agent-api-key"
      OWResourceName = "${local.resource_name_prefix}-agent-api-key"
    }
  )
}

####################
# Usage plan for the user management (agent) API
####################
resource "aws_api_gateway_usage_plan" "nrg_nrgp_oam_stage_agent_api_plan" {
  name     = "${local.common_name_prefix}-agent-api-plan"

  api_stages {
    api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_stage_agent_api_gateway.id
    stage  = aws_api_gateway_stage.nrg_nrgp_oam_stage_agent_api_stage.stage_name
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agent-api-plan"
      OWResourceName = "${local.resource_name_prefix}-agent-api-plan"
    }
  )
}

####################
# Usage plan key for the user management (agent) API
####################
resource "aws_api_gateway_usage_plan_key" "nrg_nrgp_oam_stage_agent_api_plan_key" {
  key_id        = aws_api_gateway_api_key.nrg_nrgp_oam_stage_agent_api_key.id
  key_type      = "API_KEY"
  usage_plan_id = aws_api_gateway_usage_plan.nrg_nrgp_oam_stage_agent_api_plan.id
}
