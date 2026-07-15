####################
# Create policy documents for DE account Application Runtime Access
# Used in role: svc-de-rds-execution-role-stage
####################
data "aws_iam_policy_document" "de_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerRead"
    effect  = "Allow"
    actions = local.secrets_manager_read_actions
    resources = [
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.de}:secret:secrets/kv/de/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.de}:secret:secrets/kv/app/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.de}:secret:secrets/kv/admin-creds-*"
    ]
  }
}

