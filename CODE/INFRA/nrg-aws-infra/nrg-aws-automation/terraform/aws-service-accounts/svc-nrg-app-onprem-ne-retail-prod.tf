############# Creating user nrg_app_onprem_ne_retail_prod
resource "aws_iam_user" "nrg_app_onprem_ne_retail_prod" {
  name = "svc-nrg-app-onprem-ne-retail-prod"
}

module "nrg_app_onprem_ne_retail_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.ne_retail_prod
  }

  role_name        = "svc-nrg-app-onprem-ne-retail-prod"
  role_description = "Cross-account Role for  for NRG NE-RETAIL prod"

  trusted_arns = [aws_iam_user.nrg_app_onprem_ne_retail_prod.arn]
  policy_type  = local.policy_type
  #inline_policies = {}
}

resource "aws_iam_user_policy" "nrg_app_onprem_ne_retail_prod_assume_role_policy" {
  user = aws_iam_user.nrg_app_onprem_ne_retail_prod.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_app_onprem_ne_retail_prod.role_arn}"
        ]
      }
    }
  POLICY
}