####################
# Retrieve Databricks cross-account policy
####################
data "aws_iam_policy_document" "ec2_iam_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ec2Policy"
    effect  = "Allow"
    actions = local.databricks_ec2_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "DBIAMPolicy"
    effect  = "Allow"
    actions = local.databricks_iam_actions
    resources = [
      "arn:aws:iam::*:role/aws-service-role/spot.amazonaws.com/AWSServiceRoleForEC2Spot"
    ]
    condition {
      test     = "StringLike"
      variable = "iam:AWSServiceName"
      values   = ["spot.amazonaws.com"]
    }
  }

}

data "aws_iam_policy_document" "emr_passrole_policy" {
  version = "2012-10-17"

  statement {
    sid     = "EMRPassRole"
    effect  = "Allow"
    actions = local.iam_pass_role
    resources = [
      "arn:aws:iam::${local.aws_account_id.nrg_datalake_sandbox}:role/svc-nrg-datalake-eda-ec2-iam-role-sandbox",
      "arn:aws:iam::${local.aws_account_id.nrg_datalake_sandbox}:role/svc-nrg-datalake-eda-ec2-iam-role-user-sandbox"
    ]
  }

}

data "aws_iam_policy_document" "s3_policy" {
  version = "2012-10-17"

  statement {
    sid     = "S3BasePolicyGlobalRead"
    effect  = "Allow"
    actions = local.s3_base_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid       = "S3GetAccess"
    effect    = "Allow"
    actions   = local.s3_read_actions
    resources = formatlist("%s/*", local.databricks_bucket_list)
  }

  statement {
    sid    = "S3ListBucket"
    effect = "Allow"
    actions = concat(
      local.s3_get_info,
      local.s3_list_bucket
    )
    resources = local.databricks_bucket_list
  }

}

data "aws_iam_policy_document" "combined" {
  source_policy_documents = [
    data.aws_iam_policy_document.emr_passrole_policy.json,
    data.aws_iam_policy_document.s3_policy.json,
    data.aws_iam_policy_document.ec2_iam_policy.json
  ]
}

