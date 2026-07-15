####################
# Create s3 Bucket for SAM (Lambda's and CloudFormation Templates)
# This s3 bucket is for the entire brand to store cloud resources for Serverless development
####################
resource "aws_s3_bucket" "sam_bucket" {
  bucket = "${local.ccoe_naming_standards.site}-s3-dehq-${local.environment}-${local.brand}-sam-artifacts"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3"
      OWResourceName = "${local.common_name_prefix}-s3"
    }
  )
}

resource "aws_s3_bucket" "sam_bucket_documents" {
  bucket = "${local.ccoe_naming_standards.site}-s3-dehq-${local.environment}-${local.brand}-broker-documents"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-broker-documents"
      OWResourceName = "${local.common_name_prefix}-s3-broker-documents"
    }
  )
}

####################
# Set s3 Bucket ACL for site static assets
####################
resource "aws_s3_bucket_acl" "sam_bucket" {
  depends_on = [aws_s3_bucket_ownership_controls.sam_bucket]
  bucket = aws_s3_bucket.sam_bucket.id
  acl    = "private"
}
resource "aws_s3_bucket_acl" "sam_bucket_documents" {
  depends_on = [aws_s3_bucket_ownership_controls.sam_bucket_documents]
  bucket = aws_s3_bucket.sam_bucket_documents.id
  acl    = "private"
}

####################
# Set s3 Bucket ACL for object ownership
####################

resource "aws_s3_bucket_ownership_controls" "sam_bucket" {
  bucket = aws_s3_bucket.sam_bucket.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}
resource "aws_s3_bucket_ownership_controls" "sam_bucket_documents" {
  bucket = aws_s3_bucket.sam_bucket_documents.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

####################
# Set s3 Bucket Versioning for site static assets
####################
resource "aws_s3_bucket_versioning" "sam_bucket" {
  bucket = aws_s3_bucket.sam_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}
resource "aws_s3_bucket_versioning" "sam_bucket_documents" {
  bucket = aws_s3_bucket.sam_bucket_documents.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy for site static assets
####################
resource "aws_s3_bucket_lifecycle_configuration" "sam_bucket" {
  bucket = aws_s3_bucket.sam_bucket.id

  rule {
    id     = "sam-artifacts"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "sam_bucket_documents" {
  bucket = aws_s3_bucket.sam_bucket_documents.id

  rule {
    id     = "broker-documents"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }
}