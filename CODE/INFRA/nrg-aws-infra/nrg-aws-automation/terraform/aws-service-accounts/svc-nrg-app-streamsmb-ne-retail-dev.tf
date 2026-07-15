




####################
# Project specific IAM Policies
####################


####################
# Setup ADO Service Account for prod Environment
####################
resource "aws_iam_user" "svc_nrg_apps_streamsmb_ne_retail_dev" {
  name = "svc-nrg-app-streamsmb-ne-retail-dev"
  tags = {
    team-owner = "ne-retail"
  }
}


module "terraform_cloud_nrg_app_streamsmb_ne_retail_dev" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.ne_retail_dev
  }

  role_name        = "svc-nrg-app-streamsmb-ne-retail-dev"
  role_description = "Cross-account Role for nrg streamsmb dev"

  trusted_arns = [aws_iam_user.svc_nrg_apps_streamsmb_ne_retail_dev.arn]
  policy_type  = local.policy_type
  inline_policies = {


  }
}



resource "aws_iam_user_policy" "svc_nrg_apps_streamsmb_ne_retail_dev_policy" {
  user = aws_iam_user.svc_nrg_apps_streamsmb_ne_retail_dev.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_app_streamsmb_ne_retail_dev.role_arn}"

        ]
      }
    }
  POLICY
}