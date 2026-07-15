####################
# Create s3 Bucket for SAM (Lambda's and CloudFormation Templates)
# This s3 bucket is for the entire brand to store cloud resources for Serverless development
####################
resource "aws_s3_bucket" "ee_sam_artifacts" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-sam-artifacts"
  acl           = "private"
  force_destroy = true

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  lifecycle_rule {
    id      = "sam-artifacts"
    enabled = true

    noncurrent_version_expiration {
      days = 30
    }
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-s3-sam-artifacts"
  })
}


####################
# Invoke Module to create CloudWatch log role for VPC flow logs
####################
module "ee_cloudwatch_role_stage" {
  source = "../../modules/cross-account-role"

  role_name        = "${local.company}-${local.brand}-cloudwatch-log-role-${local.environment}"
  role_description = "EE Stage Account CloudWatch Log Role"

  trusted_arns = [
    "vpc-flow-logs.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    EE_Dev_CloudWatch_Log_Access = data.aws_iam_policy_document.ee_cloudwatch_log_access.json
  }
}

####################
# Enable VPC Flow Logs
####################
resource "aws_flow_log" "ee_stage" {
  iam_role_arn    = module.ee_cloudwatch_role_stage.role_arn
  log_destination = aws_cloudwatch_log_group.ee_stage.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.ee_stage_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-flow-logs"
  })
}

####################
# Create CloudWatch Log Group
####################
resource "aws_cloudwatch_log_group" "ee_stage" {
  name = "${local.brand}-${local.environment}-vpc-log-group"
  retention_in_days = local.log_group.default_retention

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc-flow-logs"
  })
}