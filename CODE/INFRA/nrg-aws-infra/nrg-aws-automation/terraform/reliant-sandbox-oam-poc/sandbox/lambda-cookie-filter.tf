data "archive_file" "reliant_sandbox_lae_cookie_filter_zip" {
  type        = "zip"
  output_path = "${path.module}/lambdas/archive/reliant-sandbox-lae-cookie-filter.zip"
  source {
    content = templatefile("${path.module}/lambdas/source/lae-cookie-filter.js.tftpl",
    {
      TTLInMilliSecs      = 5000
    })
    filename = "lae-cookie-filter.js"
  }
  
}


resource "aws_lambda_function" "reliant-sandbox-lae-cookie-filter_function" {
  filename         = "${path.module}/lambdas/archive/reliant-sandbox-lae-cookie-filter.zip"
  function_name    = "${local.common_name_prefix}-test-app2-lae-cookie-filter-function"
  role             = module.lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "lae-cookie-filter.handler"
  runtime          = "nodejs20.x"
  source_code_hash = data.archive_file.reliant_sandbox_lae_cookie_filter_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.reliant_sandbox_lae_cookie_filter_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-test-app2-lae-cookie-filter-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-test-app2-lae-cookie-filter-function"
    }
  )
}