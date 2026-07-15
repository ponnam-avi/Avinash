####################
# Create s3 Bucket for SAM (Lambda's and CloudFormation Templates)
# This s3 bucket is for the entire brand to store cloud resources for Serverless development
####################
resource "aws_s3_bucket" "private_bucket" {
  bucket        = "${var.bucket_id}"
  force_destroy = true

  tags = "${var.tags}"
}

####################
# Set s3 Bucket ACL for SAM Artifacts
####################
resource "aws_s3_bucket_ownership_controls" "private_bucket" {
  bucket = aws_s3_bucket.private_bucket.id
  rule {
    object_ownership = "${var.object_ownership}"
  }
}

resource "aws_s3_bucket_acl" "private_bucket" {
  bucket = aws_s3_bucket.private_bucket.id
  acl    = "${var.acl}"
  depends_on = [aws_s3_bucket_ownership_controls.private_bucket]
}

####################
# Set s3 Lifecycle Policy for SAM Artifacts
####################
resource "aws_s3_bucket_lifecycle_configuration" "private_bucket" {
  bucket = aws_s3_bucket.private_bucket.id
  count = var.lifecycle_rule_id != "" ? 1 : 0

  transition_default_minimum_object_size = "varies_by_storage_class"
  rule {
    id     = "${var.lifecycle_rule_id}"
    status = "${var.lifecycle_rule_status}"

    filter {}
    noncurrent_version_expiration {
      noncurrent_days = "${var.lifecycle_rule_noncurrent_version_expiration_days}"
    }
  }
}

####################
# Set s3 Server Side Encryption for SAM Artifacts
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "private_bucket" {
  bucket = aws_s3_bucket.private_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "${var.sse_algorithm}"
    }
  }
}

resource "aws_s3_bucket_versioning" "private_bucket" {
  count = var.versioning_configuration_status != "" ? 1 : 0
  bucket = aws_s3_bucket.private_bucket.id
  versioning_configuration {
    status = "${var.versioning_configuration_status}"
  }
}

####################
# Set s3 Website Configuration for site static assets
####################
resource "aws_s3_bucket_website_configuration" "private_bucket" {
  bucket = aws_s3_bucket.private_bucket.id
  count = var.website_config_index_suffix != "" ? 1 : 0
  index_document {
    suffix = "${var.website_config_index_suffix}"
  }
}
