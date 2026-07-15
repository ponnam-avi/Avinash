#############Creating Role nrg datalake stage to invoke lambda
data "aws_iam_policy_document" "nrg_datalake_stage_lambda_access" {
  version = "2012-10-17"

  statement {
    sid    = "InvokeLambdaPermission"
    effect = "Allow"
    actions = ["lambda:InvokeFunction"]
    resources = [
      "arn:aws:lambda:us-east-1:330491591159:function:cx_one_call_ended_handler"
    ]
  }
  

}
resource "aws_iam_user" "nrg_datalake_cx_one_interface_stage" {
  name = "svc-nrg-datalake-cx-one-interface-stage"
#   providers = {
#     aws = aws.identity
#   }
}

module "nrg_datalake_cx_one_interface_stage" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_stage
  }

  role_name        = "svc-nrg-datalake-cx-one-interface-stage"
  role_description = "Cross-account Role for  for datalakestage"

  trusted_arns = [aws_iam_user.nrg_datalake_cx_one_interface_stage.arn]
  policy_type  = local.policy_type
  inline_policies = {
  NRG_Datalake_Stage_Lambda = data.aws_iam_policy_document.nrg_datalake_stage_lambda_access.json
}
}
resource "aws_iam_user_policy" "nrg_datalake_cx_one_interface_stage_assume_role_policy" {
    
  user = "svc-nrg-datalake-cx-one-interface-stage"
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_datalake_cx_one_interface_stage.role_arn}"
        ]
      }
    }
  POLICY
}
