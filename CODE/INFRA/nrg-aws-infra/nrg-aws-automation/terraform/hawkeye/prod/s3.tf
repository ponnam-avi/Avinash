####################
# Create s3 Bucket for Hawkeye prod (Function is to store Hawkeye statements)
# This s3 bucket is for Hawkeye application to store broker and commission statements
####################

resource "aws_s3_bucket" "hawkeye_prodbucket" {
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
resource "aws_s3_bucket_acl" "hawkeye_prodbucket_acl" {
  depends_on = [aws_s3_bucket_ownership_controls.hawkeye_prodbucket_ownership_controls]
  bucket = aws_s3_bucket.hawkeye_prodbucket.id
  acl    = "private"
}

resource "aws_s3_bucket_ownership_controls" "hawkeye_prodbucket_ownership_controls" {
  bucket = aws_s3_bucket.hawkeye_prodbucket.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

####################
# Set s3 Bucket Versioning for site static assets
####################
resource "aws_s3_bucket_versioning" "hawkeye_prodbucket_versioning" {
  bucket = aws_s3_bucket.hawkeye_prodbucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

#######################
#Create a bucket policy
########################
resource "aws_s3_bucket_policy" "nrg_hawkeye_prodbucketpolicy" {
  bucket = aws_s3_bucket.hawkeye_prodbucket.id

  policy = <<POLICY
  {
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Principal": "*",
            "Action": "s3:*",
            "Resource": [
		"arn:aws:s3:::awue1-s3-nrg-prod-commissions-api-hawkeye-statements",
		"arn:aws:s3:::awue1-s3-nrg-prod-commissions-api-hawkeye-statements/*"
            ],
            "Condition": {
                "StringEquals": {
                    "aws:SourceVpce": "vpce-019d143bfb462ee6a"
                }
            }
        },
        {
            "Effect": "Allow",
            "Principal": {
                "AWS": "arn:aws:iam::730335504283:role/nrg-Hawkeye-prod-ec2_s3_access_role"
            },
            "Action": "s3:*",
            "Resource": [
		"arn:aws:s3:::awue1-s3-nrg-prod-commissions-api-hawkeye-statements",
		"arn:aws:s3:::awue1-s3-nrg-prod-commissions-api-hawkeye-statements/*"
            ]
            
        }
    ]
  }
  POLICY
}
