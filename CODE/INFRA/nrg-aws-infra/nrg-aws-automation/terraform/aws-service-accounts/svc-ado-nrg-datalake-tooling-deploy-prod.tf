data "aws_iam_policy_document" "nrg_datalake_tooling_lambda_pass_role" {

  version = "2012-10-17"

  statement {
    sid     = "LambdaPassRole"
    effect  = "Allow"
    actions = local.pass_role
    resources = [
      "arn:aws:iam::680359174418:role/svc-nrg-datalake-tools-lambda-iam-role-prod"
    ]
  }

}

data "aws_iam_policy_document" "nrg_datalake_tooling_full_access" {

  version = "2012-10-17"

  statement {
    sid     = "FullAccessPolicy"
    effect  = "Allow"
    actions = concat(
      local.ssm_full_access,
      local.sqs_full_access,
      local.rds_full_access,
      local.secretsmanager_full_access,
      local.sns_full_access,
      local.ecr_full_access,
      local.cloudwatch_logs_full_access,
      local.lambda_full_access,
      local.events_full_access,
      local.cloudwatch_full_access,
      local.cloudformation_full_access  
      )
    resources = [
      "*"
    ]
  }
}



data "aws_iam_policy_document" "nrg_datalake_tooling_limited_access" {

  version = "2012-10-17"
  statement {
    sid     = "Ec2Read"
    effect  = "Allow"
    actions = local.ec2_read_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid    = "Ec2Manage"
    effect = "Allow"
    actions = local.ec2_manage_actions
    resources = [
      "*"
    ]
  }
  statement {
    sid    = "IamRead"
    effect = "Allow"
    actions = local.iam_read_actions
    resources = [
      "*"
    ]
  }


}

data "aws_iam_policy_document" "nrg_datalake_tooling_S3_Deploy" {

  version = "2012-10-17"
  statement {
    sid     = "S3GlobalRead"
    effect  = "Allow"
    actions = local.s3_file_edi
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "S3ReadObject"
    effect  = "Allow"
    actions = local.s3_read_object_actions
    resources = [
      "arn:aws:s3:::awu1-s3-prod-tools-tooling/*"
    ]
  }

  statement {
    sid     = "S3WriteObject"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::awu1-s3-prod-tools-tooling/*"
    ]
  }

  statement {
    sid     = "S3ListBucket"
    effect  = "Allow"
    actions = local.s3_list_bucket
    resources = [
      "arn:aws:s3:::awu1-s3-prod-tools-tooling"
    ]
  }
}




resource "aws_iam_user" "nrg_datalake_tooling_deploy_prod" {
  name = "svc-ado-nrg-datalake-tooling-deploy-prod"
  
}

module "nrg_datalake_tooling_deploy_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_tools_prod
  }

  role_name        = "svc-ado-nrg-datalake-tooling-deploy-prod"
  role_description = "Cross-account Role for deployment NRG Datalake Prod"

  trusted_arns = [aws_iam_user.nrg_datalake_tooling_deploy_prod.arn]
  policy_type  = local.policy_type
  inline_policies = {
  NRG_Datalake_Tooling_Prod_PassRole_Deploy = data.aws_iam_policy_document.nrg_datalake_tooling_lambda_pass_role.json,
  NRG_Datalake_Tooling_Prod_Other_Svcs_FullAccess_Deploy = data.aws_iam_policy_document.nrg_datalake_tooling_full_access.json,
  NRG_Datalake_Tooling_Prod_Other_Svcs_LimitedAccess_Deploy = data.aws_iam_policy_document.nrg_datalake_tooling_limited_access.json,
  NRG_Datalake_Tooling_Prod_S3_Deploy = data.aws_iam_policy_document.nrg_datalake_tooling_S3_Deploy.json
  }
}

resource "aws_iam_user_policy" "nrg_datalake_tooling_deploy_prod_assume_role_policy" {
  user = aws_iam_user.nrg_datalake_tooling_deploy_prod.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_datalake_tooling_deploy_prod.role_arn}"
        ]
      }
    }
  POLICY
}
