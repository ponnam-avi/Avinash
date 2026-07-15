####################
# NOTE:
#       The Application service account has a dependency on the DE Canada Dev Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Create Project specific IAM Policy for s3 buckets (SAM, www and admin buckets)
####################
data "aws_iam_policy_document" "de_canada_data_analytics_dev_s3_read_policy" {
  version     = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.s3_read_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de_canada_workspace_dev.outputs.s3_business_report_assets_bucket_id}",
      "arn:aws:s3:::${data.terraform_remote_state.de_canada_workspace_dev.outputs.s3_business_report_assets_bucket_id}/oam/*"
    ]
  }
}

####################
# Setup Application Service Account for Dev Environment
####################
resource "aws_iam_user" "app_svc_acct_user_de_canada_data_analytics_dev" {
  name = "svc-app-acct-de-canada-data-analytics-dev"
}

module "terraform_cloud_de_canada_data_analytics_dev_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.de_canada_dev
  }

  role_name        = "svc-app-acct-de-canada-data-analytics-dev"
  role_description = "Cross-account Role for Application Service Account for DE Canada Data Analytics Team"

  trusted_arns         = [aws_iam_user.app_svc_acct_user_de_canada_data_analytics_dev.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    de_canada_data_analytics_s3                     = data.aws_iam_policy_document.de_canada_data_analytics_dev_s3_read_policy.json
  }
}

resource "aws_iam_user_policy" "app_svc_acct_de_canada_data_analytics_dev_assume_role_policy" {
  user = aws_iam_user.app_svc_acct_user_de_canada_data_analytics_dev.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_de_canada_data_analytics_dev_role.role_arn}"
        ]
      }
    }
  POLICY
}