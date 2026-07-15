




####################
# Project specific IAM Policies
####################


####################
# Setup ADO Service Account for prod Environment
####################
resource "aws_iam_user" "svc_nrg_apps_streamsmb_ne_retail_stage" {
  name = "svc-nrg-app-streamsmb-ne-retail-stage"
  tags = {
    team-owner = "ne-retail"
  }
}


module "terraform_cloud_nrg_app_streamsmb_ne_retail_stage" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.ne_retail_stage
  }

  role_name        = "svc-nrg-app-streamsmb-ne-retail-stage"
  role_description = "Cross-account Role for nrg streamsmb stage"

  trusted_arns = [aws_iam_user.svc_nrg_apps_streamsmb_ne_retail_stage.arn]
  policy_type  = local.policy_type
  inline_policies = {


  }
}



resource "aws_iam_user_policy" "svc_nrg_apps_streamsmb_ne_retail_stage_policy" {
  user = aws_iam_user.svc_nrg_apps_streamsmb_ne_retail_stage.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_app_streamsmb_ne_retail_stage.role_arn}"

        ]
      }
    }
  POLICY
}