#############Creating Role nrg datalake  dev to invoke lambda
data "aws_iam_policy_document" "nrg_datalake_dev_lambda_access" {
  version = "2012-10-17"

  statement {
    sid    = "InvokeLambdaPermission"
    effect = "Allow"
    actions = ["lambda:InvokeFunction"]
    resources = [
      "arn:aws:lambda:us-east-1:125501863445:function:cx_one_call_ended_handler"
    ]
  }
  

}
resource "aws_iam_user" "nrg_datalake_cx_one_interface_dev" {
  name = "svc-nrg-datalake-cx-one-interface-dev"
#   providers = {
#     aws = aws.identity
#   }
}

module "nrg_datalake_cx_one_interface_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_dev
  }

  role_name        = "svc-nrg-datalake-cx-one-interface-dev"
  role_description = "Cross-account Role for  for datalake dev"

  trusted_arns = [aws_iam_user.nrg_datalake_cx_one_interface_dev.arn]
  policy_type  = local.policy_type
  inline_policies = {
  NRG_Datalake_Dev_Lambda = data.aws_iam_policy_document.nrg_datalake_dev_lambda_access.json
}
}
resource "aws_iam_user_policy" "nrg_datalake_cx_one_interface_dev_assume_role_policy" {
    
  user = "svc-nrg-datalake-cx-one-interface-dev"
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_datalake_cx_one_interface_dev.role_arn}"
        ]
      }
    }
  POLICY
}
