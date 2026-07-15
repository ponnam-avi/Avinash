data "aws_iam_policy_document" "mynrgapp_prelive_app_role_access" {
  version = "2012-10-17"

  statement {
    sid     = "CognitoUserPoolRead"
    effect  = "Allow"
    actions = local.cognito_read_actions
    resources = [
      for cognito_user_pool_id in data.terraform_remote_state.nrg_east_mynrgapp_workspace_prelive.outputs.cognito_user_pool_ids :      
      "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.nrg_east_prelive}:userpool/${cognito_user_pool_id}"      
    ]
  }

  statement {
    sid     = "CognitoUserPoolWrite"
    effect  = "Allow"
    actions = local.cognito_write_actions
    resources = [
      for cognito_user_pool_id in data.terraform_remote_state.nrg_east_mynrgapp_workspace_prelive.outputs.cognito_user_pool_ids :      
      "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.nrg_east_prelive}:userpool/${cognito_user_pool_id}"      
    ]
  }

  statement {
    sid     = "sesSendMailRoles"
    effect  = "Allow"
    actions = local.ses_send_mail_actions 
    resources = [      
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.nrg_east_prelive}:identity/*"
    ]
  }
  statement {
    sid     = "ses"
    effect  = "Allow"
    actions = local.ses_send_templated_email_actions
    resources = [
        "*"
    ]
  }
}

resource "aws_iam_user" "app_user_nrg_east_mynrgapp_prelive" {
  name = "svc-app-nrg-east-mynrgapp-prelive"
}

####################
# Setup nrg-east-prelive cross account role  to allow on application access to cognito, ses and other AWS resources
####################
module "terraform_cloud_app_svc_acct_nrg_east_mynrgapp_prelive" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.nrg_east_prelive
  }

  role_name            = "svc-app-acct-nrg-east-mynrgapp-prelive"
  role_description     = "Cross-account Role for Access to Cognito and other AWS resources for nrg-east-prelive account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.app_user_nrg_east_mynrgapp_prelive.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    nrg_east_prelive_mynrgapp_app_access = data.aws_iam_policy_document.mynrgapp_prelive_app_role_access.json
  }
}

resource "aws_iam_user_policy" "app_user_nrg_east_mynrgapp_assume_role_policy_prelive" {
  user = aws_iam_user.app_user_nrg_east_mynrgapp_prelive.id
  name = "CrossAccountRoles"
 
  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_app_svc_acct_nrg_east_mynrgapp_prelive.role_arn}"
        ]
      }
    }
  POLICY
}
