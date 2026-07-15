




####################
# Project specific IAM Policies
####################
####################
# Setup ADO Service Account for prod Environment
####################
resource "aws_iam_user" "svc_nrg_apps_streamsmb_ne_retail_prod" {
  name = "svc-nrg-app-streamsmb-ne-retail-prod"
  tags = {
    team-owner = "ne-retail"
  }
}


module "terraform_cloud_nrg_app_streamsmb_ne_retail_prod" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.ne_retail_prod
  }

  role_name        = "svc-nrg-app-streamsmb-ne-retail-prod"
  role_description = "Cross-account Role for nrg streamsmb prod"

  trusted_arns = [aws_iam_user.svc_nrg_apps_streamsmb_ne_retail_prod.arn]
  policy_type  = local.policy_type
  inline_policies = {
   


  }
}



resource "aws_iam_user_policy" "svc_nrg_apps_streamsmb_ne_retail_prod_policy" {
  user = aws_iam_user.svc_nrg_apps_streamsmb_ne_retail_prod.id
  name = "CrossAccountRoles"
  

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_app_streamsmb_ne_retail_prod.role_arn}"

        ]
      }
    }
  POLICY
}