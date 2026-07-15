data "aws_iam_policy_document" "cloudhealth" {
  version = "2012-10-17"

  statement {
    sid     = "cloudhealth"
    effect  = "Allow"
    actions = local.cloudhealth_perms
    resources = [
      "*"
    ]
  }
}