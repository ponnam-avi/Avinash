####################
# Policy for the email sender Cognito trigger function key
####################
data "aws_iam_policy_document" "nrg_nrgp_oam_dev_cognito_email_sender_key_policy" {
  statement {
    sid       = "Root"
    effect    = "Allow"
    actions   = local.kms_admin_actions
    resources = ["*"]

    principals {
      type        = "AWS"
      identifiers = [
        "arn:aws:iam::${local.aws_account_id.homeprotection_dev}:root"
      ]
    }
  }

  statement {
    sid       = "Lambda"
    effect    = "Allow"
    actions   = local.kms_consumer_actions
    resources = ["*"]

    principals {
      type        = "AWS"
      identifiers = [
        data.terraform_remote_state.nrgp_hpwl_dev.outputs.lambda_execution_role_arn
      ]
    }
  }

  statement {
    sid       = "Cognito"
    effect    = "Allow"
    actions   = local.kms_producer_actions
    resources = ["*"]

    principals {
      type = "Service"
      identifiers = ["cognito-idp.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [local.aws_account_id.homeprotection_dev]
    }

    condition {
      test     = "ArnLike"
      variable = "aws:SourceArn"
      values   = [for environment, pool in  aws_cognito_user_pool.nrg_nrgp_oam_dev_oam_users: pool.arn]
    }
  }
}

####################
# Email sender Cognito trigger function key
####################
resource "aws_kms_key" "nrg_nrgp_oam_dev_cognito_email_sender_key" {
  description              = "Key for securing data between Cognito and email sender Lambda functuion"
  policy                   = data.aws_iam_policy_document.nrg_nrgp_oam_dev_cognito_email_sender_key_policy.json
  deletion_window_in_days  = 30
  enable_key_rotation      = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-cognito-email-sender"
      OWResourceName = "${local.resource_name_prefix}-cognito-email-sender"
    }
  )
}

####################
# Email sender Cognito trigger function key alias
####################
resource "aws_kms_alias" "nrg_nrgp_oam_dev_cognito_email_sender_key_alias" {
  name          = "alias/${local.common_name_prefix}-cognito-email-sender"
  target_key_id = aws_kms_key.nrg_nrgp_oam_dev_cognito_email_sender_key.key_id
}
