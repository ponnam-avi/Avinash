data "aws_iam_policy_document" "ses_sender" {
  statement {
    actions   = ["ses:SendRawEmail"]
    resources = ["*"]
  }
}

resource "aws_iam_policy" "ses_sender" {
  name        = "ses_sender"
  description = "Allows sending of e-mails via Simple Email Service"
  policy      = data.aws_iam_policy_document.ses_sender.json
}

resource "aws_iam_user_policy_attachment" "smtp_policy_attachment" {
  user       = aws_iam_user.smtp_user.name
  policy_arn = aws_iam_policy.ses_sender.arn
}

resource "aws_iam_user" "smtp_user" {
  name = "svc-${local.common_name_prefix}-${local.zone_prefix}-smtp-user"
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.ccoe_naming_standards.site}-iam-${local.environment}-${local.brand}-smtp-user"
      OWResourceName = "${local.ccoe_naming_standards.site}-iam-${local.environment}-${local.brand}-smtp-user"
  })
}

resource "aws_iam_access_key" "smtp_user_access_key" {
  user    = aws_iam_user.smtp_user.name  
}

####################
# Create Common Secrets for SMTP credentials
####################
resource "aws_secretsmanager_secret" "smtp_admin_creds" {
  name                    = "secrets/kv/admin/smtp-creds"
  description             = "smtp credentials"  
  recovery_window_in_days = 30

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-smtp-creds"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-smtp-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "app_common_creds_version" {
  secret_id     = aws_secretsmanager_secret.smtp_admin_creds.id
  secret_string = jsonencode({id: aws_iam_access_key.smtp_user_access_key.id, password: aws_iam_access_key.smtp_user_access_key.ses_smtp_password_v4})
}