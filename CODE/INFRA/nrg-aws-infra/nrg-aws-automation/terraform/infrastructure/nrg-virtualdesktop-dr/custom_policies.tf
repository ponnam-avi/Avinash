####################
# Create policy documents for VPC
####################
data "aws_iam_policy_document" "nrg_virtualdesktop_dr_cloudwatch_log_access" {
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
