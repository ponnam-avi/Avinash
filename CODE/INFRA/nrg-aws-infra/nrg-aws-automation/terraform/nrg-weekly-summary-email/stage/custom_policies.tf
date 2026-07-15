####################
# Create policy documents for Weekly Summary Email Application Runtime Access
# Used in role: svc-nrg-wse-lambda-execution-role-stage
####################
data "aws_iam_policy_document" "nrg_wse_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.nrg_stage_wse_api_gw.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.nrg_stage_wse_api_gw.id}"
    ]
  }
}

data "aws_iam_policy_document" "nrg_wse_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nrg_stage}:function:*"
    ]
  }
}
