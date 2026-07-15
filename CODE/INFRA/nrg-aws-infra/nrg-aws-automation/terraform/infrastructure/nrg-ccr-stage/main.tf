####################
# Create s3 Bucket for SAM (Lambda's and CloudFormation Templates)
# This s3 bucket is for the entire brand to store cloud resources for Serverless development
####################
resource "aws_s3_bucket" "nrg_ccr_sam_artifacts" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-ccr-sam-artifacts"
  force_destroy = false

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-ccr-sam-artifacts"
      OWResourceName = "${local.common_name_prefix}-s3-ccr-sam-artifacts"
    }
  )
}

####################
# Set s3 Bucket ACL for SAM Artifacts
####################
resource "aws_s3_bucket_ownership_controls" "nrg_ccr_sam_artifacts" {
  bucket = aws_s3_bucket.nrg_ccr_sam_artifacts.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}
resource "aws_s3_bucket_acl" "nrg_ccr_sam_artifacts" {
  bucket = aws_s3_bucket.nrg_ccr_sam_artifacts.id
  acl    = "private"
  depends_on = [aws_s3_bucket_ownership_controls.nrg_ccr_sam_artifacts]
}

####################
# Set s3 Lifecycle Policy for SAM Artifacts
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_ccr_sam_artifacts" {
  bucket = aws_s3_bucket.nrg_ccr_sam_artifacts.id

  rule {
    id     = "sam-artifacts"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }

  rule {
    id     = "incomplete-multipart-uploads"
    status = "Enabled"
    filter {
      prefix = ""
    }
    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }
  }
}

####################
# Set s3 Server Side Encryption for SAM Artifacts
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_ccr_sam_artifacts" {
  bucket = aws_s3_bucket.nrg_ccr_sam_artifacts.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 public access block
####################
resource "aws_s3_bucket_public_access_block" "nrg_ccr_sam_public_block" {
  bucket = aws_s3_bucket.nrg_ccr_sam_artifacts.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}


####################
# Invoke Module to create CloudWatch log role for VPC flow logs
####################
module "ccr_stage_cloudwatch_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "${local.company}-${local.brand}-cloudwatch-log-role-${local.environment}"
  role_description = "${local.account}  Account CloudWatch Log Role"

  trusted_arns = [
    "vpc-flow-logs.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    "${local.account}_${local.environment}_CloudWatch_Log_Access" = data.aws_iam_policy_document.ccr_stage_cloudwatch_log_access.json
  }
}

####################
# Enable VPC Flow Logs
####################
resource "aws_flow_log" "ccr_stage_flow_log" {
  iam_role_arn    = module.ccr_stage_cloudwatch_role.role_arn
  log_destination = aws_cloudwatch_log_group.ccr_stage_log_group.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.ccr_stage_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.vpc_flowlog_name}"
  })
}

####################
# Create CloudWatch Log Group
####################
resource "aws_cloudwatch_log_group" "ccr_stage_log_group" {
  name = "${local.brand}-${local.environment}-vpc-log-group"
}

resource "null_resource" "dummy" {}
