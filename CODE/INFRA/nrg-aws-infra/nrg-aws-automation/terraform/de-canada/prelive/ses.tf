####################
# Create SES sender email identity for Cognito
####################
resource "aws_ses_email_identity" "ders_cognito_from_email" {
  email = local.ders_cognito_messaging_config.cognito_from_email
}

resource "aws_ses_email_identity" "dep_cognito_from_email" {
  email = local.dep_cognito_messaging_config.cognito_from_email
}
