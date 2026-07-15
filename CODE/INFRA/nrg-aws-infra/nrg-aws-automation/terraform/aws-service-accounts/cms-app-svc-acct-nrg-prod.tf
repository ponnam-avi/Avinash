####################
# Setup App Service Account for allowing uploads/updates to file on Ops s3 bucket
####################
resource "aws_iam_user" "cms_app_svc_acct_nrg_stage_user" {
  name = "cms-app-svc-acct-nrg-stage"
}

module "terraform_cloud_cms_app_svc_acct_nrg_stage" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.nrg_stage
  }

  role_name            = "cms-app-svc-acct-nrg-stage"
  role_description     = "Cross-account Role for CMS Apps to perform CMS (AEM) operations"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.cms_app_svc_acct_nrg_stage_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    CMS_Apps_NRG_Stage_CF_Cache_Access = data.aws_iam_policy_document.nrg_stage_ops_cloudfront_clear_cache_policy.json
  }
}

####################
# Policy document to clear cloudfront cache
####################
data "aws_iam_policy_document" "nrg_stage_ops_cloudfront_clear_cache_policy" {
  version = "2012-10-17"

  statement {
    sid     = "CloudFrontCacheAccess"
    effect  = "Allow"
    actions = local.cloudfront_cache_actions
    resources = [
      "*"
    ]
  }
}

####################
# Assume Role Policy for CMS APP User
####################
resource "aws_iam_user_policy" "cms_app_svc_acct_nrg_stage_user_assume_role_policy" {
  user = aws_iam_user.cms_app_svc_acct_nrg_stage_user.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_cms_app_svc_acct_nrg_stage.role_arn}"
        ]
      }
    }
  POLICY
}