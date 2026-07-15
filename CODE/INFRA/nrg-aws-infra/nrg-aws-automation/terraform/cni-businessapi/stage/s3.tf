####################
# Create s3 Bucket for SAM (Lambda's and CloudFormation Templates)
# This s3 bucket is for the entire brand to store cloud resources for Serverless development
####################
resource "aws_s3_bucket" "sam_bucket_documents" {
  bucket = "${local.ccoe_naming_standards.site}-s3-nrg-${local.environment}-${local.enrollapi_project}-myaccount-documents"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.company}-${local.brand}-${local.enrollapi_project}-${local.environment}-s3-myaccount-documents"
      OWResourceName = "${local.company}-${local.brand}-${local.enrollapi_project}-${local.environment}-s3-myaccount-documents"
    }
  )
}

####################
# Set s3 Bucket ACL for site static assets
####################
resource "aws_s3_bucket_acl" "sam_bucket_documents" {
  depends_on = [aws_s3_bucket_ownership_controls.sam_bucket_documents]
  bucket = aws_s3_bucket.sam_bucket_documents.id
  acl    = "private"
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
resource "aws_s3_bucket_versioning" "sam_bucket_documents" {
  bucket = aws_s3_bucket.sam_bucket_documents.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy for site static assets
####################
resource "aws_s3_bucket_lifecycle_configuration" "sam_bucket_documents" {
  bucket = aws_s3_bucket.sam_bucket_documents.id

  rule {
    id     = "myaccount-documents"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }
}