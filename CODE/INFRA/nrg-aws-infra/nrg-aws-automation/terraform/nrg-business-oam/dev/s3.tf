####################
# Create s3 Bucket for SAM (Lambda's and CloudFormation Templates)
# This s3 bucket is for the entire brand to store cloud resources for Serverless development
####################
resource "aws_s3_bucket" "sam_bucket" {
  bucket = "${local.ccoe_naming_standards.site}-s3-business-oam-${local.environment}-${local.brand}-sam-artifacts"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3"
      OWResourceName = "${local.common_name_prefix}-s3"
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

####################
# Set s3 Bucket ACL for object ownership
####################

resource "aws_s3_bucket_ownership_controls" "sam_bucket" {
  bucket = aws_s3_bucket.sam_bucket.id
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

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_static_asset_policy_oam" {
  bucket = aws_s3_bucket.sam_bucket.id
  policy = data.aws_iam_policy_document.s3_static_assets_policy_doc_oam.json
}
