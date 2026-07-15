####################
# SES sender email identity for Cognito user pool
####################
resource "aws_ses_email_identity" "nrg_nrgp_oam_dev_customer_care_identity" {
  for_each = toset(local.user_api_stacks)
  email    = local.oam_customer_care_identity[each.key]
}

####################
# SES sender domain identity for Cognito user pool
####################
resource "aws_ses_domain_identity" "nrg_nrgp_oam_dev_test_users_identity" {
  for_each = toset(local.user_api_stacks)
  domain   = local.oam_test_users_identity[each.key]
}

resource "aws_ses_domain_identity_verification" "nrg_nrgp_oam_dev_test_users_identity_verification" {
  for_each = toset(local.user_api_stacks)
  domain   = aws_ses_domain_identity.nrg_nrgp_oam_dev_test_users_identity[each.key].id
}

####################
# SES rule set for @hptest.nrgprotects.com
####################
resource "aws_ses_receipt_rule_set" "nrg_nrgp_oam_dev_test_users_ruleset" {
  rule_set_name = "${local.common_name_prefix}-test-users"
}

resource "aws_ses_receipt_rule" "nrg_nrgp_oam_dev_test_users_rule" {
  name          = "${local.common_name_prefix}-test-users"
  rule_set_name = aws_ses_receipt_rule_set.nrg_nrgp_oam_dev_test_users_ruleset.id
  recipients    = values(local.oam_test_users_identity)
  enabled       = true
  scan_enabled  = true

  s3_action {
    bucket_name = aws_s3_bucket.nrg_nrgp_oam_dev_mail_inbox_bucket.id
    position    = 1
  }
}
