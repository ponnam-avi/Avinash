#############Creating nrg_app_onprem_ne_retail_qa
resource "aws_iam_user" "nrg_app_onprem_ne_retail_qa" {
  name = "svc-nrg-app-onprem-ne-retail-qa"
}

module "nrg_app_onprem_ne_retail_qa" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.ne_retail_stage
  }

  role_name        = "svc-nrg-app-onprem-ne-retail-qa"
  role_description = "Cross-account Role for  for NRG NE-RETAIL qa"

  trusted_arns = [aws_iam_user.nrg_app_onprem_ne_retail_qa.arn]
  policy_type  = local.policy_type
  #inline_policies = {}
}

resource "aws_iam_user_policy" "nrg_app_onprem_ne_retail_qa_assume_role_policy" {
  user = aws_iam_user.nrg_app_onprem_ne_retail_qa.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_app_onprem_ne_retail_qa.role_arn}"
        ]
      }
    }
  POLICY
}
