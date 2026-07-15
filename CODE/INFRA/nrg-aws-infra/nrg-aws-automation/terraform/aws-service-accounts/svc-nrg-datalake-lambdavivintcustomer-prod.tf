#############Creating Role nrg datalake tooling prod to invoke lambda
data "aws_iam_policy_document" "nrg_datalake_tooling_prod_lambda_access" {
  version = "2012-10-17"

  statement {
    sid    = "InvokeLambdaPermission"
    effect = "Allow"
    actions = ["lambda:InvokeFunction"]
    resources = [
      "arn:aws:lambda:us-east-1:680359174418:function:get_sharing_consent_sent_status"
    ]
  }
  

}
data "aws_iam_user" "nrg_datalake_lambdavivintcustomer_prod" {
  user_name = "svc-nrg-datalake-lambdavivintcustomer-prod"
#   providers = {
#     aws = aws.identity
#   }
}

module "nrg_datalake_lambdavivintcustomer_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_tools_prod
  }

  role_name        = "svc-nrg-datalake-digitalconsentrole-prod"
  role_description = "Cross-account Role for  for datalake tooling prod"

  trusted_arns = [data.aws_iam_user.nrg_datalake_lambdavivintcustomer_prod.arn]
  policy_type  = local.policy_type
  inline_policies = {
  NRG_Datalake_Tooling_Prod_Lambda = data.aws_iam_policy_document.nrg_datalake_tooling_prod_lambda_access.json
}
}
resource "aws_iam_user_policy" "nrg_datalake_lambdavivintcustomer_prod_assume_role_policy" {
    
  user = "svc-nrg-datalake-lambdavivintcustomer-prod"
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_datalake_lambdavivintcustomer_prod.role_arn}"
        ]
      }
    }
  POLICY
}
