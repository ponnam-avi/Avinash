####################
# User management (agent) API
####################
resource "aws_api_gateway_rest_api" "nrg_nrgp_oam_dev_agent_api_gateway" {
  for_each          = toset(local.agent_api_stacks)
  name              = "${local.common_name_prefix}-agent-api-${each.key}"
  description       = "User management API for Home Protection portals"
  put_rest_api_mode = "merge"

  endpoint_configuration {
    types            = ["REGIONAL"]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agent-api-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-agent-api-${each.key}"
    }
  )
}

####################
# CORS catch all resource for the user management (agent) API
####################
resource "aws_api_gateway_resource" "nrg_nrgp_oam_dev_agent_api_cors_resource" {
  for_each    = toset(local.agent_api_stacks)
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_agent_api_gateway[each.key].id
  parent_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_agent_api_gateway[each.key].root_resource_id
  path_part   = "{proxy+}"
}

####################
# CORS method for the user management (agent) API
####################
resource "aws_api_gateway_method" "nrg_nrgp_oam_dev_agent_api_cors_method" {
  for_each      = toset(local.agent_api_stacks)
  rest_api_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_agent_api_gateway[each.key].id
  resource_id   = aws_api_gateway_resource.nrg_nrgp_oam_dev_agent_api_cors_resource[each.key].id
  http_method   = "OPTIONS"
  authorization = "NONE"
}

####################
# CORS integration for the user management (agent) API
####################
resource "aws_api_gateway_integration" "nrg_nrgp_oam_dev_agent_api_cors_integration" {
  for_each    = toset(local.agent_api_stacks)
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_agent_api_gateway[each.key].id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_dev_agent_api_cors_resource[each.key].id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_dev_agent_api_cors_method[each.key].http_method
  type        = "MOCK"

  request_templates = {
    "application/json" = jsonencode({ statusCode = 200 })
  }
}

####################
# CORS method response for the user management (agent) API
####################
resource "aws_api_gateway_method_response" "nrg_nrgp_oam_dev_agent_api_cors_method_response" {
  for_each    = toset(local.agent_api_stacks)
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_agent_api_gateway[each.key].id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_dev_agent_api_cors_resource[each.key].id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_dev_agent_api_cors_method[each.key].http_method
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
resource "aws_api_gateway_integration_response" "nrg_nrgp_oam_dev_agent_api_cors_integration_response" {
  for_each    = toset(local.agent_api_stacks)
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_agent_api_gateway[each.key].id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_dev_agent_api_cors_resource[each.key].id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_dev_agent_api_cors_method[each.key].http_method
  status_code = aws_api_gateway_method_response.nrg_nrgp_oam_dev_agent_api_cors_method_response[each.key].status_code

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
resource "aws_api_gateway_method_settings" "nrg_nrgp_oam_dev_agent_api_method_settings" {
  for_each    = toset(local.agent_api_stacks)
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_agent_api_gateway[each.key].id
  stage_name  = aws_api_gateway_stage.nrg_nrgp_oam_dev_agent_api_stage[each.key].stage_name
  method_path = "*/*"

  settings {
    metrics_enabled = true
    logging_level   = "INFO"
  }
}

####################
# Default stage for the user management (agent) API
####################
resource "aws_api_gateway_stage" "nrg_nrgp_oam_dev_agent_api_stage" {
  for_each      = toset(local.agent_api_stacks)
  deployment_id = aws_api_gateway_deployment.nrg_nrgp_oam_dev_agent_api_deployment[each.key].id
  rest_api_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_agent_api_gateway[each.key].id
  stage_name    = "api"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agent-api-stage-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-agent-api-stage-${each.key}"
    }
  )
}

####################
# Deployment for the user management (agent) API
####################
resource "aws_api_gateway_deployment" "nrg_nrgp_oam_dev_agent_api_deployment" {
  for_each    = toset(local.agent_api_stacks)
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_agent_api_gateway[each.key].id
  description = "Created by the Terraform run"

  depends_on = [
    aws_api_gateway_resource.nrg_nrgp_oam_dev_agent_api_cors_resource,
    aws_api_gateway_method.nrg_nrgp_oam_dev_agent_api_cors_method,
    aws_api_gateway_integration.nrg_nrgp_oam_dev_agent_api_cors_integration,
    aws_api_gateway_method_response.nrg_nrgp_oam_dev_agent_api_cors_method_response,
    aws_api_gateway_integration_response.nrg_nrgp_oam_dev_agent_api_cors_integration_response
  ]

  lifecycle {
    create_before_destroy = true
  }

  triggers = {
    redeployment = sha1(jsonencode([
      aws_api_gateway_resource.nrg_nrgp_oam_dev_agent_api_cors_resource,
      aws_api_gateway_method.nrg_nrgp_oam_dev_agent_api_cors_method,
      aws_api_gateway_integration.nrg_nrgp_oam_dev_agent_api_cors_integration,
      aws_api_gateway_method_response.nrg_nrgp_oam_dev_agent_api_cors_method_response,
      aws_api_gateway_integration_response.nrg_nrgp_oam_dev_agent_api_cors_integration_response
    ]))
  }
}

####################
# Policy for the user management (agent) API
####################
resource "aws_api_gateway_rest_api_policy" "nrg_nrgp_oam_dev_agent_api_policy" {
  for_each    = toset(local.agent_api_stacks)
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_agent_api_gateway[each.key].id
  policy      = data.aws_iam_policy_document.nrg_nrgp_oam_dev_agent_api_policy_document[each.key].json
}

####################
# Policy document for the user management (agent) API
####################
data "aws_iam_policy_document" "nrg_nrgp_oam_dev_agent_api_policy_document" {
  for_each = toset(local.agent_api_stacks)

  statement {
    effect = "Allow"

    principals {
      type        = "AWS"
      identifiers = ["*"]
    }

    actions   = ["execute-api:Invoke"]
    resources = ["${aws_api_gateway_rest_api.nrg_nrgp_oam_dev_agent_api_gateway[each.key].execution_arn}/*/*/*"]
  }
}


####################
# Custom domain for the user management (agent) API
####################
resource "aws_api_gateway_domain_name" "nrg_nrgp_oam_dev_agent_api_domain" {
  for_each = toset(local.agent_api_stacks)

  regional_certificate_arn = aws_acm_certificate_validation.nrg_nrgp_oam_dev_agent_api_cert_validation[each.key].certificate_arn
  domain_name              = "${local.agent_api_domain_names[each.key]}.${local.zone_prefix}.${local.root_domain}"
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agent-api-domain-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-agent-api-domain-${each.key}"
    }
  )
}

####################
# Zone record for the user management (agent) API
####################
resource "aws_route53_record" "nrg_nrgp_oam_dev_agent_api_zone" {
  for_each = toset(local.agent_api_stacks)

  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_dev.outputs.homeprotection_dev_private_zone_id
  name    = aws_api_gateway_domain_name.nrg_nrgp_oam_dev_agent_api_domain[each.key].domain_name
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.nrg_nrgp_oam_dev_agent_api_domain[each.key].regional_domain_name
    zone_id                = aws_api_gateway_domain_name.nrg_nrgp_oam_dev_agent_api_domain[each.key].regional_zone_id
    evaluate_target_health = true
  }
}

####################
# TLS certificate for the user management (agent) API
####################
resource "aws_acm_certificate" "nrg_nrgp_oam_dev_agent_api_cert" {
  for_each = toset(local.agent_api_stacks)

  domain_name       = "${local.agent_api_domain_names[each.key]}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agent-api-cert-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-agent-api-cert-${each.key}"
    }
  )
}

####################
# TLS certificate validation for the user management (agent) API
####################
resource "aws_acm_certificate_validation" "nrg_nrgp_oam_dev_agent_api_cert_validation" {
  for_each = toset(local.agent_api_stacks)

  certificate_arn = aws_acm_certificate.nrg_nrgp_oam_dev_agent_api_cert[each.key].arn

  timeouts {
    create = "1m"
  }
}

####################
# Custom domain mapping for the user management (agent) API
####################
resource "aws_api_gateway_base_path_mapping" "nrg_nrgp_oam_dev_agent_api_mapping" {
  for_each = toset(local.agent_api_stacks)

  api_id      = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_agent_api_gateway[each.key].id
  stage_name  = aws_api_gateway_stage.nrg_nrgp_oam_dev_agent_api_stage[each.key].stage_name
  domain_name = aws_api_gateway_domain_name.nrg_nrgp_oam_dev_agent_api_domain[each.key].domain_name
}

####################
# API key for the user management (agent) API
####################
resource "aws_api_gateway_api_key" "nrg_nrgp_oam_dev_agent_api_key" {
  for_each = toset(local.agent_api_stacks)
  name     = "${local.common_name_prefix}-agent-api-key-${each.key}"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agent-api-key-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-agent-api-key-${each.key}"
    }
  )
}

####################
# Usage plan for the user management (agent) API
####################
resource "aws_api_gateway_usage_plan" "nrg_nrgp_oam_dev_agent_api_plan" {
  for_each = toset(local.agent_api_stacks)
  name     = "${local.common_name_prefix}-agent-api-plan-${each.key}"

  api_stages {
    api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_agent_api_gateway[each.key].id
    stage  = aws_api_gateway_stage.nrg_nrgp_oam_dev_agent_api_stage[each.key].stage_name
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agent-api-plan-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-agent-api-plan-${each.key}"
    }
  )
}

####################
# Usage plan key for the user management (agent) API
####################
resource "aws_api_gateway_usage_plan_key" "nrg_nrgp_oam_dev_agent_api_plan_key" {
  for_each      = toset(local.agent_api_stacks)
  key_id        = aws_api_gateway_api_key.nrg_nrgp_oam_dev_agent_api_key[each.key].id
  key_type      = "API_KEY"
  usage_plan_id = aws_api_gateway_usage_plan.nrg_nrgp_oam_dev_agent_api_plan[each.key].id
}
