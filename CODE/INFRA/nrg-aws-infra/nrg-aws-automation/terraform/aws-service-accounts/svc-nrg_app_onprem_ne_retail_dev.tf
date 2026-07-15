

#####Creating IAM USER NE Retail Dev

resource "aws_iam_user" "nrg_app_onprem_ne_retail_dev" {
  name = "svc-nrg-app-onprem-ne-retail-dev"
}

module "nrg_app_onprem_ne_retail_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.ne_retail_dev
  }

  role_name        = "svc-nrg-app-onprem-ne-retail-dev"
  role_description = "Cross-account Role for  for NRG NE-RETAIL Dev"

  trusted_arns = [aws_iam_user.nrg_app_onprem_ne_retail_dev.arn]
  policy_type  = local.policy_type
  # inline_policies = {}
  
}

resource "aws_iam_user_policy" "nrg_app_onprem_ne_retail_dev_assume_role_policy" {
  user = aws_iam_user.nrg_app_onprem_ne_retail_dev.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_app_onprem_ne_retail_dev.role_arn}"
        ]
      }
    }
  POLICY
}

