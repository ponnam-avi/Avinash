
####################
# Create policy documents for VPC
####################
data "aws_iam_policy_document" "nrg_brokerapi_cloudwatch_log_access" {
  version = "2012-10-17"

  statement {
    sid     = "CloudWatchLogManage"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      "*"
    ]
  }
}

####################
# Create IAM Policy Document for Runtime role to read Documents s3 Bucket
####################
data "aws_iam_policy_document" "nrg_brokerapi_prelive_s3_plan_documents_bucket_policy" {
   statement {
    sid = "ApiGwS3IntegrationReadWriteAccess"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${aws_s3_bucket.sam_bucket.arn}/*"]
  }

  statement {
    sid = "ApiGwS3IntegrationListAccess"

    actions = local.s3_list_bucket

    resources = ["${aws_s3_bucket.sam_bucket.arn}*"]
  }
}

#####################
# Create IAM Policy Document for NRG Business OAM s3 Site Static Assets Bucket
#####################
data "aws_iam_policy_document" "s3_static_assets_policy_doc_oam" {
  statement {
    sid = "s3StaticAssetsReadWriteAccess"

    actions = ["*"]
    effect = "Allow"
    resources = ["${aws_s3_bucket.sam_bucket.arn}/*"]

    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::339713164837:role/svc-ado-nrg-business-oam-deploy-stage"]
    }
  }
}