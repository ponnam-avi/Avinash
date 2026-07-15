data "aws_iam_policy_document" "nrg_datalake_forecasting_prod_lambda_invoke" {
  version = "2012-10-17"

  statement {
  sid = "InvokeLambdaPermission"
	effect = "Allow"
	actions = ["lambda:InvokeFunction"]
	resources = [
    "arn:aws:lambda:us-east-1:558224281434:function:trigger-airflow-dag-lambda*"
    ]
  }

}


resource "aws_iam_user" "nrg_datalake_load_forecasting_prod" {
  name = "svc-nrg-datalake-load-forecasting-prod"
}

module "nrg_datalake_load_forecasting_prod" {
  source  = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  version = "0.0.2"
  providers = {
    aws = aws.nrg_datalake_prod
  }

  role_name        = "svc-nrg-datalake-load-forecasting-prod"
  role_description = "Cross-account Role for Load Forecasting NRG Datalake prod"

  trusted_arns = [aws_iam_user.nrg_datalake_load_forecasting_prod.arn]
  policy_type  = local.policy_type
  inline_policies = {
    NRG_Datalake_Prod_Lambda_invoke = data.aws_iam_policy_document.nrg_datalake_forecasting_prod_lambda_invoke.json
    
  }
}

resource "aws_iam_user_policy" "nrg_datalake_prod_load_forecasting_assume_role_policy" {
  user = aws_iam_user.nrg_datalake_load_forecasting_prod.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_datalake_load_forecasting_prod.role_arn}"
        ]
      }
    }
  POLICY
}
