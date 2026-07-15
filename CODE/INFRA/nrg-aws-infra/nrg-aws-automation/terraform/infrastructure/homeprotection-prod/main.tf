
#####################
# Invoke Module to create CloudWatch log role for VPC flow logs
#####################
module "homeprotection_prod_cloudwatch_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "${local.company}-${local.brand}-cloudwatch-log-role-${local.environment}"
  role_description = "NRG homeprotection Prod Account CloudWatch Log Role"

  trusted_arns = [
    "vpc-flow-logs.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_homeprotection_prod_CloudWatch_Log_Access = data.aws_iam_policy_document.homeprotection_prod_cloudwatch_log_access.json
  }
}

####################
# Enable VPC Flow Logs
####################
resource "aws_flow_log" "homeprotection_prod" {
  iam_role_arn    = module.homeprotection_prod_cloudwatch_role.role_arn
  log_destination = aws_cloudwatch_log_group.homeprotection_prod.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.homeprotection_prod_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-flow-logs"
  })
}

####################
# Create CloudWatch Log Group
####################
resource "aws_cloudwatch_log_group" "homeprotection_prod" {
  name = "${local.brand}-${local.environment}-vpc-log-group"
}

####################
# Create s3 Bucket for SAM (Lambda's and CloudFormation Templates)
# This s3 bucket is for the entire brand to store cloud resources for Serverless development
####################
resource "aws_s3_bucket" "sam_bucket" {
  bucket = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-sam-artifacts"

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-s3"
  })
}

resource "aws_s3_bucket_acl" "sam_bucket" {
  bucket = aws_s3_bucket.sam_bucket.bucket
  acl    = "private"
}

resource "aws_s3_bucket_server_side_encryption_configuration" "sam_bucket" {
  bucket = aws_s3_bucket.sam_bucket.bucket

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "sam_bucket" {
  bucket = aws_s3_bucket.sam_bucket.bucket

  rule {
    id     = "sam-artifacts"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }
}
