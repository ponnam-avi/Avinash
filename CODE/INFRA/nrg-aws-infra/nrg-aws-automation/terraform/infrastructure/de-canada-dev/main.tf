####################
# Create s3 Bucket for SAM (Lambda's and CloudFormation Templates)
# This s3 bucket is for the entire brand to store cloud resources for Serverless development
####################
resource "aws_s3_bucket" "de_canada_sam_artifacts" {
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
module "de_canada_dev_cloudwatch_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "${local.company}-${local.brand}-cloudwatch-log-role-${local.environment}"
  role_description = "NRG canada Dev Account CloudWatch Log Role"

  trusted_arns = [
    "vpc-flow-logs.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_de_canada_dev_CloudWatch_Log_Access = data.aws_iam_policy_document.de_canada_dev_cloudwatch_log_access.json
  }
}

####################
# Enable VPC Flow Logs
####################
resource "aws_flow_log" "de_canada_dev" {
  iam_role_arn    = module.de_canada_dev_cloudwatch_role.role_arn
  log_destination = aws_cloudwatch_log_group.de_canada_dev.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.de_canada_dev_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-flow-logs"
  })
}

####################
# Create CloudWatch Log Group
####################
resource "aws_cloudwatch_log_group" "de_canada_dev" {
  name = "${local.brand}-${local.environment}-vpc-log-group"
}

resource "null_resource" "dummy" {}
