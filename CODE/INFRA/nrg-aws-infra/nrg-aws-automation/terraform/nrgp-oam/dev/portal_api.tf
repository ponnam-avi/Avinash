####################
# Portal management API
####################
resource "aws_api_gateway_rest_api" "nrg_nrgp_oam_dev_portal_api_gateway" {
  for_each          = toset(local.portal_api_stacks)
  name              = "${local.common_name_prefix}-portal-api-${each.key}"
  description       = "Portal management API for Home Protection portals"

  endpoint_configuration {
    types            = ["PRIVATE"]
    vpc_endpoint_ids = [data.terraform_remote_state.nrgp_hpwl_dev.outputs.vpc_endpoint_api]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-portal-api-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-portal-api-${each.key}"
    }
  )
}

####################
# CORS catch all resource for the portal management API
####################
resource "aws_api_gateway_resource" "nrg_nrgp_oam_dev_portal_api_cors_resource" {
  for_each    = toset(local.portal_api_stacks)
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_portal_api_gateway[each.key].id
  parent_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_portal_api_gateway[each.key].root_resource_id
  path_part   = "{proxy+}"
}

####################
# CORS method for the portal management API
####################
resource "aws_api_gateway_method" "nrg_nrgp_oam_dev_portal_api_cors_method" {
  for_each      = toset(local.portal_api_stacks)
  rest_api_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_portal_api_gateway[each.key].id
  resource_id   = aws_api_gateway_resource.nrg_nrgp_oam_dev_portal_api_cors_resource[each.key].id
  http_method   = "OPTIONS"
  authorization = "NONE"
}

####################
# CORS integration for the portal management API
####################
resource "aws_api_gateway_integration" "nrg_nrgp_oam_dev_portal_api_cors_integration" {
  for_each    = toset(local.portal_api_stacks)
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_portal_api_gateway[each.key].id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_dev_portal_api_cors_resource[each.key].id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_dev_portal_api_cors_method[each.key].http_method
  type        = "MOCK"

  request_templates = {
    "application/json" = jsonencode({ statusCode = 200 })
  }
}

####################
# CORS method response for the portal management API
####################
resource "aws_api_gateway_method_response" "nrg_nrgp_oam_dev_portal_api_cors_method_response" {
  for_each    = toset(local.portal_api_stacks)
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_portal_api_gateway[each.key].id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_dev_portal_api_cors_resource[each.key].id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_dev_portal_api_cors_method[each.key].http_method
  status_code = 200

  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = true
    "method.response.header.Access-Control-Allow-Methods" = true
    "method.response.header.Access-Control-Allow-Origin"  = true
  }
}

####################
# CORS integration response for the portal management API
####################
resource "aws_api_gateway_integration_response" "nrg_nrgp_oam_dev_portal_api_cors_integration_response" {
  for_each    = toset(local.portal_api_stacks)
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_portal_api_gateway[each.key].id
  resource_id = aws_api_gateway_resource.nrg_nrgp_oam_dev_portal_api_cors_resource[each.key].id
  http_method = aws_api_gateway_method.nrg_nrgp_oam_dev_portal_api_cors_method[each.key].http_method
  status_code = aws_api_gateway_method_response.nrg_nrgp_oam_dev_portal_api_cors_method_response[each.key].status_code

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
# Method settings for the portal management API
####################
resource "aws_api_gateway_method_settings" "nrg_nrgp_oam_dev_portal_api_method_settings" {
  for_each    = toset(local.portal_api_stacks)
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_portal_api_gateway[each.key].id
  stage_name  = aws_api_gateway_stage.nrg_nrgp_oam_dev_portal_api_stage[each.key].stage_name
  method_path = "*/*"

  settings {
    metrics_enabled = true
    logging_level   = "INFO"
  }
}

####################
# Default stage for the portal management API
####################
resource "aws_api_gateway_stage" "nrg_nrgp_oam_dev_portal_api_stage" {
  for_each      = toset(local.portal_api_stacks)
  deployment_id = aws_api_gateway_deployment.nrg_nrgp_oam_dev_portal_api_deployment[each.key].id
  rest_api_id   = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_portal_api_gateway[each.key].id
  stage_name    = "api"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-portal-api-stage-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-portal-api-stage-${each.key}"
    }
  )
}

####################
# Deployment for the portal management API
####################
resource "aws_api_gateway_deployment" "nrg_nrgp_oam_dev_portal_api_deployment" {
  for_each    = toset(local.portal_api_stacks)
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_portal_api_gateway[each.key].id
  description = "Created by the Terraform run"

  depends_on = [
    aws_api_gateway_resource.nrg_nrgp_oam_dev_portal_api_cors_resource,
    aws_api_gateway_method.nrg_nrgp_oam_dev_portal_api_cors_method,
    aws_api_gateway_integration.nrg_nrgp_oam_dev_portal_api_cors_integration,
    aws_api_gateway_method_response.nrg_nrgp_oam_dev_portal_api_cors_method_response,
    aws_api_gateway_integration_response.nrg_nrgp_oam_dev_portal_api_cors_integration_response
  ]

  lifecycle {
    create_before_destroy = true
  }

  triggers = {
    redeployment = sha1(jsonencode([
      aws_api_gateway_resource.nrg_nrgp_oam_dev_portal_api_cors_resource,
      aws_api_gateway_method.nrg_nrgp_oam_dev_portal_api_cors_method,
      aws_api_gateway_integration.nrg_nrgp_oam_dev_portal_api_cors_integration,
      aws_api_gateway_method_response.nrg_nrgp_oam_dev_portal_api_cors_method_response,
      aws_api_gateway_integration_response.nrg_nrgp_oam_dev_portal_api_cors_integration_response
    ]))
  }
}

####################
# Policy for the portal management API
####################
resource "aws_api_gateway_rest_api_policy" "nrg_nrgp_oam_dev_portal_api_policy" {
  for_each    = toset(local.portal_api_stacks)
  rest_api_id = aws_api_gateway_rest_api.nrg_nrgp_oam_dev_portal_api_gateway[each.key].id
  policy      = data.aws_iam_policy_document.nrg_nrgp_oam_dev_portal_api_policy_document[each.key].json
}

####################
# Policy document for the portal management API
####################
data "aws_iam_policy_document" "nrg_nrgp_oam_dev_portal_api_policy_document" {
  for_each = toset(local.portal_api_stacks)

  statement {
    effect = "Allow"

    principals {
      type        = "AWS"
      identifiers = ["*"]
    }

    actions   = ["execute-api:Invoke"]
    resources = ["${aws_api_gateway_rest_api.nrg_nrgp_oam_dev_portal_api_gateway[each.key].execution_arn}/*/*/*"]
  }

  statement {
    effect = "Deny"

    principals {
      type        = "AWS"
      identifiers = ["*"]
    }

    actions   = ["execute-api:Invoke"]
    resources = ["${aws_api_gateway_rest_api.nrg_nrgp_oam_dev_portal_api_gateway[each.key].execution_arn}/*/*/*"]

    condition {
      test     = "StringNotEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrgp_hpwl_dev.outputs.vpc_endpoint_api]
    }
  }
}
