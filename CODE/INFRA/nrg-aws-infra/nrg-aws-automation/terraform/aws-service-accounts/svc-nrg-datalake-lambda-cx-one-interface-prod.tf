#############Creating Role nrg datalake prod to invoke lambda
data "aws_iam_policy_document" "nrg_datalake_prod_lambda_access" {
  version = "2012-10-17"

  statement {
    sid    = "InvokeLambdaPermission"
    effect = "Allow"
    actions = ["lambda:InvokeFunction"]
    resources = [
      "arn:aws:lambda:us-east-1:558224281434:function:cx_one_call_ended_handler"
    ]
  }
  

}
resource "aws_iam_user" "nrg_datalake_cx_one_interface_prod" {
  name = "svc-nrg-datalake-cx-one-interface-prod"
#   providers = {
#     aws = aws.identity
#   }
}

module "nrg_datalake_cx_one_interface_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_prod
  }

  role_name        = "svc-nrg-datalake-cx-one-interface-prod"
  role_description = "Cross-account Role for  for datalakeprod"

  trusted_arns = [aws_iam_user.nrg_datalake_cx_one_interface_prod.arn]
  policy_type  = local.policy_type
  inline_policies = {
  NRG_Datalake_prod_Lambda = data.aws_iam_policy_document.nrg_datalake_prod_lambda_access.json
}
}
resource "aws_iam_user_policy" "nrg_datalake_cx_one_interface_prod_assume_role_policy" {
    
  user = "svc-nrg-datalake-cx-one-interface-prod"
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_datalake_cx_one_interface_prod.role_arn}"
        ]
      }
    }
  POLICY
}
