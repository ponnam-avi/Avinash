####################
# Create s3 Bucket for SAM (Lambda's and CloudFormation Templates)
# This s3 bucket is for the entire brand to store cloud resources for Serverless development
####################
resource "aws_s3_bucket" "de_canada_sam_artifacts" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-sam-artifacts"
  force_destroy = false

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-sam-artifacts"
      OWResourceName = "${local.common_name_prefix}-s3-sam-artifacts"
    }
  )
}

####################
# To keep ACL on bucket; todo: bring aws recommended setting 'BucketOwnerEnforce'
# and remove acl
####################
resource "aws_s3_bucket_ownership_controls" "de_canada_sam_artifacts" {
  bucket = aws_s3_bucket.de_canada_sam_artifacts.id
  rule {
    object_ownership = "ObjectWriter"
  }
}


####################
# Set s3 Bucket ACL for SAM Artifacts
####################
resource "aws_s3_bucket_acl" "de_canada_sam_artifacts" {
  bucket = aws_s3_bucket.de_canada_sam_artifacts.id
  acl    = "private"
  depends_on = [aws_s3_bucket_ownership_controls.de_canada_sam_artifacts]
}

####################
# Set s3 Bucket Versioning for SAM Artifacts
####################
resource "aws_s3_bucket_versioning" "de_canada_sam_artifacts" {
  bucket = aws_s3_bucket.de_canada_sam_artifacts.id
  versioning_configuration {
    status = "Disabled"
  }
}

####################
# Set s3 Lifecycle Policy for SAM Artifacts
####################
resource "aws_s3_bucket_lifecycle_configuration" "de_canada_sam_artifacts" {
  bucket = aws_s3_bucket.de_canada_sam_artifacts.id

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
resource "aws_s3_bucket_server_side_encryption_configuration" "de_canada_sam_artifacts" {
  bucket = aws_s3_bucket.de_canada_sam_artifacts.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 public access block
####################
resource "aws_s3_bucket_public_access_block" "de_canada_sam_artifacts_public_block" {
  bucket = aws_s3_bucket.de_canada_sam_artifacts.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

####################
# Invoke Module to create CloudWatch log role for VPC flow logs
####################
module "de_canada_prod_cloudwatch_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "${local.company}-${local.brand}-cloudwatch-log-role-${local.environment}"
  role_description = "NRG canada Prod Account CloudWatch Log Role"

  trusted_arns = [
    "vpc-flow-logs.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_de_canada_prod_CloudWatch_Log_Access = data.aws_iam_policy_document.de_canada_prod_cloudwatch_log_access.json
  }
}

####################
# Enable VPC Flow Logs
####################
resource "aws_flow_log" "de_canada_prod" {
  iam_role_arn    = module.de_canada_prod_cloudwatch_role.role_arn
  log_destination = aws_cloudwatch_log_group.de_canada_prod.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.de_canada_prod_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-flow-logs"
  })
}

####################
# Create CloudWatch Log Group
####################
resource "aws_cloudwatch_log_group" "de_canada_prod" {
  name = "${local.brand}-${local.environment}-vpc-log-group"
}

resource "null_resource" "dummy" {}
