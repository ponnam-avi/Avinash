# CloudWatch Log Group
resource "aws_cloudwatch_log_group" "lambda_logs" {
  name              = "/aws/lambda/mcp-proxy-lambda"
  retention_in_days = 30

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-mcp-proxy-lambda"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mcp-proxy-lambda"
  })
}





# Create deployment package
/*
data "archive_file" "lambda_zip" {

  depends_on = [null_resource.install_dependencies]

  type        = "zip"
  source_dir  = "${path.module}/lambdas/source/mcp-proxy/lambda_build"
  output_path = "${path.module}/lambdas/archive/mcp-proxy_package.zip"
  
  excludes = [
    "__pycache__",
    "*.pyc",
    ".git",
    ".gitignore",
    "README.md",
    "DEPLOYMENT.md",
    "COMPARISON.md",
    "CONVERSION_SUMMARY.md",
    "config.json.example",
    "deploy.sh",
    "deploy.bat",
    "template.yaml",
    "test_lambda.py",
    "requirements.txt",
    "terraform"
  ]
} */

# Lambda function
resource "aws_lambda_function" "mcp_proxy_lambda" {
  
  s3_bucket         = "awu1-s3-sandbox-reliant-test-sa-sm"
  s3_key            = "mcp-proxy-lambda.zip"
  
  #filename         = data.archive_file.lambda_zip.output_path
  function_name    = "mcp-proxy-function"
  role            = module.lambda_at_edge_execution_role_sandbox.role_arn
  handler         = "lambda_function.lambda_handler"
  runtime         = "python3.9"
  timeout         = 15
  memory_size     = 256
  #source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  description = "MCP Proxy Lambda Function - Aggregates multiple MCP servers"

  environment {
    variables = merge(
      {
        AWS_LAMBDA_LOG_LEVEL = "DEBUG"
      },
      local.agentcore_secrets_kv != "" ? {
        BACKEND_CONFIG_JSON = local.agentcore_secrets_kv
      } : {}
    )
  }



  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-mcp-proxy-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mcp-proxy-function"
    }
  )
}


# Lambda function URL (alternative to API Gateway for simple HTTP access)
resource "aws_lambda_function_url" "mcp_proxy_url" {
  function_name      = aws_lambda_function.mcp_proxy_lambda.function_name
  authorization_type = "NONE"
/*
  cors {
    allow_credentials = false
    allow_origins     = var.cors_allow_origins
    allow_methods     = var.cors_allow_methods
    allow_headers     = var.cors_allow_headers
    expose_headers    = ["date", "keep-alive"]
    max_age          = 86400
  }
*/

}