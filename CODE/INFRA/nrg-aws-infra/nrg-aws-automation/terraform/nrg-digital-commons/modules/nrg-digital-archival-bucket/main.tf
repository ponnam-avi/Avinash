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
# Set s3 Bucket ACL for Archival Buckets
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

resource "aws_s3_bucket_public_access_block" "private_bucket" {
  bucket = aws_s3_bucket.private_bucket.id

  block_public_acls       = "${var.block_public_acls}"
  block_public_policy     = "${var.block_public_policy}"
  ignore_public_acls      = "${var.ignore_public_acls}"
  restrict_public_buckets = "${var.restrict_public_buckets}"
}


####################
# Set s3 Lifecycle Policy for Archival Buckets
####################
resource "aws_s3_bucket_lifecycle_configuration" "private_bucket" {
  bucket = aws_s3_bucket.private_bucket.id
  count = var.lifecycle_rule_id != "" ? 1 : 0
  rule {
    id     = "${var.lifecycle_rule_id}"
    status = "${var.lifecycle_rule_status}"

    filter {
      prefix = var.lifecycle_rule_filter_prefix != "" ? var.lifecycle_rule_filter_prefix : "" 
    }
    transition {
      days          = "${var.lifecycle_rule_glacier_transition_days}"
      storage_class = "GLACIER_IR"
    }

    noncurrent_version_expiration {
      noncurrent_days = "${var.lifecycle_rule_noncurrent_version_expiration_days}"
    }
  }
}

####################
# Set s3 Server Side Encryption for Archival Buckets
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

