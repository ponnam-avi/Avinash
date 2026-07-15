############# IAM user nrg_app_onprem_ne_retail_pt
resource "aws_iam_user" "nrg_app_onprem_ne_retail_pt" {
  name = "svc-nrg-app-onprem-ne-retail-pt"
}

module "nrg_app_onprem_ne_retail_pt" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.ne_retail_stage
  }

  role_name        = "svc-nrg-app-onprem-ne-retail-pt"
  role_description = "Cross-account Role for  for NRG NE-RETAIL pt"

  trusted_arns = [aws_iam_user.nrg_app_onprem_ne_retail_pt.arn]
  policy_type  = local.policy_type
  #inline_policies = { }
}

resource "aws_iam_user_policy" "nrg_app_onprem_ne_retail_pt_assume_role_policy" {
  user = aws_iam_user.nrg_app_onprem_ne_retail_pt.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_app_onprem_ne_retail_pt.role_arn}"
        ]
      }
    }
  POLICY
}

