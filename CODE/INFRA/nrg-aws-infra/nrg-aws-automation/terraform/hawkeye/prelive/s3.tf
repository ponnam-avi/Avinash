####################
# Create s3 Bucket for Hawkeye prod (Function is to store Hawkeye statements)
# This s3 bucket is for Hawkeye application to store broker and commission statements
####################

resource "aws_s3_bucket" "hawkeye_prelivebucket" {
  bucket = "${local.ccoe_naming_standards.site}-s3-nrg-${local.environment}-${local.project}-hawkeye-statements"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.company}-${local.brand}-${local.project}-${local.environment}-s3"
      OWResourceName = "${local.company}-${local.brand}-${local.project}-${local.environment}-s3"
    }
  )
}

##########################################
# Set s3 Bucket ACL for site static assets
##########################################
resource "aws_s3_bucket_acl" "hawkeye_prelivebucket_acl" {
  depends_on = [aws_s3_bucket_ownership_controls.hawkeye_prelivebucket_ownership_controls]
  bucket = aws_s3_bucket.hawkeye_prelivebucket.id
  acl    = "private"
}

resource "aws_s3_bucket_ownership_controls" "hawkeye_prelivebucket_ownership_controls" {
  bucket = aws_s3_bucket.hawkeye_prelivebucket.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

####################
# Set s3 Bucket Versioning for site static assets
####################
resource "aws_s3_bucket_versioning" "hawkeye_prelivebucket_versioning" {
  bucket = aws_s3_bucket.hawkeye_prelivebucket.id
  versioning_configuration {
    status = "Enabled"
  }
}
#######################
#Create a bucket policy
########################
resource "aws_s3_bucket_policy" "nrg_hawkeye_prelivebucketpolicy" {
  bucket = aws_s3_bucket.hawkeye_prelivebucket.id

  policy = <<POLICY
  {
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Principal": "*",
            "Action": "s3:*",
            "Resource": [
		"arn:aws:s3:::awue1-s3-nrg-prelive-commissions-api-hawkeye-statements",
		"arn:aws:s3:::awue1-s3-nrg-prelive-commissions-api-hawkeye-statements/*"
            ],
            "Condition": {
                "StringEquals": {
                    "aws:SourceVpce": "vpce-09209a2e2b951c09d"
                }
            }
        },
        {
            "Effect": "Allow",
            "Principal": {
                "AWS": "arn:aws:iam::590183809256:role/nrg-Hawkeye-prelive-ec2-s3-accessrole"
            },
            "Action": "s3:*",
            "Resource": [
		"arn:aws:s3:::awue1-s3-nrg-prelive-commissions-api-hawkeye-statements",
		"arn:aws:s3:::awue1-s3-nrg-prelive-commissions-api-hawkeye-statements/*"
            ]
            
        }
    ]
  }
  POLICY
}
