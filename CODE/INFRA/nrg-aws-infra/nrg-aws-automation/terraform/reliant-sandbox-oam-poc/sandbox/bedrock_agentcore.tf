locals {
  # Get references to custom header details from secrets manager
  agentcore_secrets_kv = nonsensitive(data.aws_secretsmanager_secret_version.agentcore_secrets_version.secret_string)

}

# =============================================================================
# Data Sources
# =============================================================================

# IAM assume role policy for Bedrock AgentCore service
data "aws_iam_policy_document" "gateway_assume_role" {
  statement {
    effect = "Allow"
    
    principals {
      type        = "Service"
      identifiers = ["bedrock-agentcore.amazonaws.com","lambda.amazonaws.com"]
    }
    
    actions = ["sts:AssumeRole"]
    
    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [local.aws_account_id.reliant_sandbox]
    }
  }
}

# =============================================================================
# CloudWatch Resources for Cognito Logging
# =============================================================================

# CloudWatch Log Group for Cognito User Pool
resource "aws_cloudwatch_log_group" "cognito_logs" {
  name              = "/aws/cognito/userpool/bedrock-gateway-user-pool"
  retention_in_days = 14
  
  tags = local.common_tags
}

# IAM role for Cognito to write to CloudWatch
resource "aws_iam_role" "cognito_log_role" {
  name = "bedrock-gateway-cognito-log-role"
  
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "cognito-idp.amazonaws.com"
        }
      }
    ]
  })
  
  tags = local.common_tags
}

# IAM policy for Cognito CloudWatch logging
resource "aws_iam_policy" "cognito_log_policy" {
  name        = "bedrock-gateway-cognito-log-policy"
  description = "Allow Cognito to write logs to CloudWatch"
  
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:DescribeLogGroups",
          "logs:DescribeLogStreams",
          "logs:PutLogEvents"
        ]
        Resource = [
          aws_cloudwatch_log_group.cognito_logs.arn,
          "${aws_cloudwatch_log_group.cognito_logs.arn}:*"
        ]
      }
    ]
  })
  
  tags = local.common_tags
}

# Attach policy to role
resource "aws_iam_role_policy_attachment" "cognito_log_policy_attachment" {
  role       = aws_iam_role.cognito_log_role.name
  policy_arn = aws_iam_policy.cognito_log_policy.arn
}

# IAM policy for gateway permissions
data "aws_iam_policy_document" "gateway_permissions" {
  statement {
    effect = "Allow"
    
    actions = [
      "bedrock:InvokeModel",
      "bedrock:InvokeModelWithResponseStream",
      "logs:CreateLogGroup",
      "logs:CreateLogStream",
      "logs:PutLogEvents"
    ]
    
    resources = ["*"]
  }
  
  statement {
    effect = "Allow"
    
    actions = [
      "cognito-idp:DescribeUserPool",
      "cognito-idp:GetUser"
    ]
    
    resources = [aws_cognito_user_pool.jwt_source.arn]
  }

  /*
 statement {
    sid    = "AmazonBedrockAgentCoreGatewayLambdaProd"
    effect = "Allow"

    actions = [
      "lambda:InvokeFunction",
    ]

    resources = [
      aws_lambda_function.postman_mcp_interceptor_fn.arn,
    ]
  } */
   statement {
    sid    = "AmazonBedrockAgentCoreGatewayLambdaProd"
    effect = "Allow"

    actions = [
      "lambda:InvokeFunction",
    ]

    resources = [
      aws_lambda_function.mcp_proxy_lambda.arn,
    ]
  } 

}

# =============================================================================
# IAM Resources
# =============================================================================

resource "aws_iam_role" "gateway_role" {
  name               = "agentcore-gateway-gateway-role"
  description        = "IAM role for Bedrock AgentCore Gateway"
  assume_role_policy = data.aws_iam_policy_document.gateway_assume_role.json
  
  tags = local.common_tags
}

resource "aws_iam_policy" "gateway_policy" {
  name        = "agentcore-gateway-gateway-policy"
  description = "IAM policy for Bedrock AgentCore Gateway permissions"
  policy      = data.aws_iam_policy_document.gateway_permissions.json
  
  tags = local.common_tags
}

resource "aws_iam_role_policy_attachment" "gateway_policy_attachment" {
  role       = aws_iam_role.gateway_role.name
  policy_arn = aws_iam_policy.gateway_policy.arn
}



# =============================================================================
# Cognito User Pool (JWT Authorizer Source)
# =============================================================================

resource "aws_cognito_user_pool" "jwt_source" {
  name = "agentcore-gateway-user-pool"
  
  # Auto-verified attributes
  auto_verified_attributes = ["email"]
  
  # Username configuration
  username_attributes = ["email"]
  
  username_configuration {
    case_sensitive = false
  }
  
  # Password policy with secure defaults
  password_policy {
    minimum_length                   = 12
    require_lowercase                = true
    require_numbers                  = true
    require_symbols                  = true
    require_uppercase                = true
    temporary_password_validity_days = 7
  }
  
  # Account recovery settings
  account_recovery_setting {
    recovery_mechanism {
      name     = "verified_email"
      priority = 1
    }
  }
  
  # Admin create user configuration
  admin_create_user_config {
    allow_admin_create_user_only = false
    
    invite_message_template {
      email_message = "Your temporary password is {####} and your username is {username}."
      email_subject = "Your temporary password for agentcore-gateway"
      sms_message   = "Your temporary password is {####} and your username is {username}."
    }
  }
  
  # Email configuration for verification messages
  email_configuration {
    email_sending_account = "COGNITO_DEFAULT"
  }
  
  # Verification message template
  verification_message_template {
    default_email_option = "CONFIRM_WITH_CODE"
    email_message       = "Your verification code is {####}."
    email_subject       = "Verification code for agentcore-gateway"
  }
  
  # Schema for standard attributes
  schema {
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true
    name                     = "email"
    required                 = true
    
    string_attribute_constraints {
      min_length = 1
      max_length = 256
    }
  }
  
  # Advanced security features
  user_pool_add_ons {
    advanced_security_mode = "AUDIT"
  }
  
  # Deletion protection
  deletion_protection = "ACTIVE"
  
  tags = local.common_tags
}

resource "aws_cognito_user_pool_domain" "main" {
  domain       = "agentcore-gateway-client-domain"
  user_pool_id = aws_cognito_user_pool.jwt_source.id
}

# Cognito Resource Server for custom scopes
resource "aws_cognito_resource_server" "bedrock_gateway" {
  identifier = "bedrock-gateway"
  name       = "Bedrock Gateway Resource Server"
  user_pool_id = aws_cognito_user_pool.jwt_source.id
  
  scope {
    scope_name        = "all"
    scope_description = "Get access to all API Gateway endpoints."
  }
}

# Cognito User Pool Log Delivery Configuration
resource "aws_cognito_log_delivery_configuration" "main" {
  user_pool_id = aws_cognito_user_pool.jwt_source.id
  
  log_configurations {
    cloud_watch_logs_configuration {
      log_group_arn = aws_cloudwatch_log_group.cognito_logs.arn
    }
    event_source = "userNotification"
    log_level    = "ERROR"
  }
  
  log_configurations {
    cloud_watch_logs_configuration {
      log_group_arn = aws_cloudwatch_log_group.cognito_logs.arn
    }
    event_source = "userAuthEvents"
    log_level    = "INFO"
  }
  
  depends_on = [
    aws_iam_role_policy_attachment.cognito_log_policy_attachment
  ]
}

# Cognito User Pool Client for JWT token generation
resource "aws_cognito_user_pool_client" "jwt_client" {
  name         = "agentcore-gateway-client"
  user_pool_id = aws_cognito_user_pool.jwt_source.id
  
  # OAuth configuration
  generate_secret                      = true
  allowed_oauth_flows                  = ["client_credentials"] 
  allowed_oauth_flows_user_pool_client = true
  allowed_oauth_scopes                 = ["bedrock-gateway/all"]
  
  # Supported identity providers
  supported_identity_providers = ["COGNITO"]
  
  # Token validity
  access_token_validity  = 1  # 1 hour
  id_token_validity      = 1  # 1 hour
  refresh_token_validity = 24 # 24 hours
  
  token_validity_units {
    access_token  = "hours"
    id_token      = "hours"
    refresh_token = "hours"
  }
  
  # Prevent user existence errors
  prevent_user_existence_errors = "ENABLED"
  
  # Explicit auth flows
  explicit_auth_flows = [
    "ALLOW_ADMIN_USER_PASSWORD_AUTH",
    "ALLOW_CUSTOM_AUTH",
    "ALLOW_USER_PASSWORD_AUTH",
    "ALLOW_USER_SRP_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH"
  ]
}

# =============================================================================
# Bedrock AgentCore Gateway
# =============================================================================

resource "aws_bedrockagentcore_gateway" "main" {
  name        = "bedrock-gateway"
  description = "AWS Bedrock AgentCore Gateway with Cognito JWT Authorization"
  role_arn    = aws_iam_role.gateway_role.arn
  
  # Authorization configuration
  authorizer_type = "CUSTOM_JWT"
  # Protocol configuration
  protocol_type = "MCP"
  exception_level = "DEBUG"

/*
  interceptor_configuration {
        interception_points = ["REQUEST"]

        interceptor {
          lambda {
            arn = aws_lambda_function.postman_mcp_interceptor_fn.arn
          }
        }

        input_configuration {
          pass_request_headers = true
        }
}
*/

  authorizer_configuration {
    custom_jwt_authorizer {
      discovery_url    = "https://cognito-idp.${local.aws_region}.amazonaws.com/${aws_cognito_user_pool.jwt_source.id}/.well-known/openid-configuration"
      //allowed_audience = [aws_cognito_user_pool_client.jwt_client.id]
      allowed_clients  = [aws_cognito_user_pool_client.jwt_client.id]      
    }
  }
  

  
  protocol_configuration {
    mcp {
      instructions       = "Gateway for handling Model Context Protocol requests with semantic search capabilities"
      search_type        = "SEMANTIC"
      supported_versions = ["2025-03-26", "2025-06-18"]
    }
  }

  tags = local.common_tags
  
  # Ensure Cognito resources are created first
  depends_on = [
    aws_cognito_user_pool.jwt_source,
    aws_cognito_user_pool_client.jwt_client,
    aws_iam_role_policy_attachment.gateway_policy_attachment
  ]
}

# Remote MCP Target for Postman Minimal Endpoint
resource "aws_bedrockagentcore_gateway_target" "mcp_proxy" {
  gateway_identifier = aws_bedrockagentcore_gateway.main.gateway_id
  name               = "mcp-proxy"
  description        = "MCP proxy server endpoint"
  
  credential_provider_configuration {
    gateway_iam_role {}
  }
  target_configuration {
    mcp {
      /*
      mcp_server {
        //endpoint = "https://mcp.postman.com/minimal"
        //endpoint = "https://api.orcasecurity.io/mcp"
        endpoint = "https://sb-test-gw.${local.zone_prefix}.${local.root_domain}"
      }*/
      lambda {
        lambda_arn = aws_lambda_function.mcp_proxy_lambda.arn
        tool_schema {
          s3 {
            uri = "s3://awu1-s3-sandbox-reliant-test-sa-sm/mcp-proxy-tool-schema.json"
          }
        }
      }

    }
  }
}

####################
# Create Secrets whose values will be managed by Terraform
####################
resource "aws_secretsmanager_secret" "agentcore_secrets" {
  name                    = "secrets/kv/app/agentcore/common-creds"
  description             = "NRG Digital AgentCore Secrets"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agentcore-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-agentcore-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "agentcore_secrets" {
  secret_id     = aws_secretsmanager_secret.agentcore_secrets.id
  secret_string = "replace-custom-values-in-aws-console"
}

data "aws_secretsmanager_secret_version" "agentcore_secrets_version" {
  secret_id = aws_secretsmanager_secret.agentcore_secrets.id
}

####################
# Create Lambda function to be used as postman mcp interceptor
####################
/*
data "archive_file" "postman_mcp_interceptor_zip" {
  type        = "zip"
  output_path = "${path.module}/lambdas/archive/postman-mcp-interceptor.zip"
  source {
  content = templatefile("${path.module}/lambdas/source/la-postman-mcp-interceptor.tftpl", {
  target_mcp = "https://mcp.postman.com/minimal"})
  filename = "la-postman-mcp-interceptor.py"
  }
}

resource "aws_lambda_function" "postman_mcp_interceptor_fn" {
  filename         = data.archive_file.postman_mcp_interceptor_zip.output_path
  function_name    = "${local.common_name_prefix}-postman-mcp-interceptor-fn"
  role             = aws_iam_role.gateway_role.arn
  handler          = "la-postman-mcp-interceptor.lambda_handler"
  runtime          = "python3.14"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.postman_mcp_interceptor_zip.output_base64sha256
  timeout          = 5
  environment {
    variables = {
      BEARER_TOKEN = jsondecode(local.agentcore_secrets_kv).postman_api_key
    }
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-postman-mcp-interceptor-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-postman-mcp-interceptor-fn"
    }
  )
}

*/

####################
# Create VPC Endpoint for accessing ALB from VPC
####################
resource "aws_vpc_endpoint" "reliant_sandbox_alb" {
  vpc_id              = data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.elasticloadbalancing"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.agentcore_poc_applb_sg.id]
  subnet_ids          = values(data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.core_app_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-ssm"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-ssm"
    }
  )
}