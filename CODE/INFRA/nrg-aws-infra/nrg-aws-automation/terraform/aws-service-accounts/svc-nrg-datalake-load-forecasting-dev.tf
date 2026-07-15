data "aws_iam_policy_document" "nrg_datalake_forecasting_dev_lambda_invoke" {
  version = "2012-10-17"

  statement {
  sid = "InvokeLambdaPermission"
	effect = "Allow"
	actions = ["lambda:InvokeFunction"]
	resources = [
    "arn:aws:lambda:us-east-1:125501863445:function:trigger-airflow-dag-lambda*"
    ]
  }

}


resource "aws_iam_user" "nrg_datalake_load_forecasting_dev" {
  name = "svc-nrg-datalake-load-forecasting-dev"
}

module "nrg_datalake_load_forecasting_dev" {
  source  = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  version = "0.0.2"
  providers = {
    aws = aws.nrg_datalake_dev
  }

  role_name        = "svc-nrg-datalake-load-forecasting-dev"
  role_description = "Cross-account Role for Load Forecasting NRG Datalake Dev"

  trusted_arns = [aws_iam_user.nrg_datalake_load_forecasting_dev.arn]
  policy_type  = local.policy_type
  inline_policies = {
    NRG_Datalake_Dev_Lambda_invoke = data.aws_iam_policy_document.nrg_datalake_forecasting_dev_lambda_invoke.json
    
  }
}


resource "aws_iam_user_policy" "nrg_datalake_dev_load_forecasting_assume_role_policy" {
  user = aws_iam_user.nrg_datalake_load_forecasting_dev.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_datalake_load_forecasting_dev.role_arn}"
        ]
      }
    }
  POLICY
}