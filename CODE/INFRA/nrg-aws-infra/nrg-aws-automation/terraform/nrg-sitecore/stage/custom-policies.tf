####################
# Create policy documents for NRG Sitecore Application Runtime Access
# Used in role: svc-nrg-nrg-sitecore-ec2-iam-role-stage
####################
data "aws_iam_policy_document" "nrg_sitecore_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "AllowGetSecretValue"
    effect  = "Allow"
    actions = ["secretsmanager:GetSecretValue"]
    resources = [
      data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_ad_service_account_secret_arn,
      data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_ad_fsx_service_account_secret_arn
    ]
  }
}

data "aws_iam_policy_document" "nrg_sitecore_kms_access" {
  version = "2012-10-17"

  statement {
    sid     = "AllowKMSDecrypt"
    effect  = "Allow"
    actions = ["kms:Decrypt"]
    resources = [
      data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_kms_shared_key_arn
    ]
  }
}

####################
# Create IAM Policy Document for s3 Logs Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "s3_logs_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = ["s3:GetObject"]

    resources = [
      "${aws_s3_bucket.nrg_sitecore_logs.arn}/*"
    ]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }
}

####################
# Create IAM Policy Document for ec2 Instances to Write Logs to CloudWatch
####################
data "aws_iam_policy_document" "nrg_stage_ec2_cloudwatch_access" {
  statement {
    sid = "ec2CloudWatchAccess"

    effect = "Allow"

    actions = local.cloudwatch_log_write_actions
    resources = [
      "*"
    ]
  }
}

####################
# Create IAM Policy Document for Accessing ec2
####################
data "aws_iam_policy_document" "nrg_stage_ec2_access" {
  version = "2012-10-17"

  statement {
    sid     = "AllowEC2Read"
    effect  = "Allow"
    actions = local.ec2_read_actions
    resources = [
      "*"
    ]
  }
}
