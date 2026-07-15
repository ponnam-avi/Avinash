data "aws_iam_policy_document" "nrg_datalake_stage_powerbi_s3_access" {
  version = "2012-10-17"

  statement {
    sid       = "S3ReadObject"
    effect    = "Allow"
    actions   = local.s3_read_actions
    resources = formatlist("%s/*", local.svc_acct_stage_read_access_buckets)
  }

  statement {
    sid    = "S3Write"
    effect = "Allow"
    actions = [
      "s3:Put*"
    ]
    resources = formatlist("%s/*", local.svc_acct_stage_write_access_buckets)
  }

  statement {
    sid    = "S3ReadBucket"
    effect = "Allow"
    actions = concat(
      local.s3_get_info,
      local.s3_list_bucket
    )
    resources = local.svc_acct_stage_read_access_buckets
  }
}

data "aws_iam_policy_document" "nrg_datalake_stage_powerbi_deploy_access" {
  version = "2012-10-17"

  statement {
    sid     = "LakeFormationAccess"
    effect  = "Allow"
    actions = local.lakeformation_read_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "AthenaAll"
    effect  = "Allow"
    actions = local.athena_all_workgroups
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "AthenaWgrp"
    effect  = "Allow"
    actions = local.athena_workgroup_specific
    resources = [
      "arn:aws:athena:${local.aws_region}:${local.aws_account_id.nrg_datalake_stage}:workgroup/Business-Intelligence-Wgrp"
    ]
  }

  statement {
    sid     = "GlueReadAccess"
    effect  = "Allow"
    actions = local.glue_read_access
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "S3BasePolicyGlobalRead"
    effect  = "Allow"
    actions = local.s3_explicit_read_actions
    resources = [
      "*"
    ]
  }

}

resource "aws_iam_user" "nrg_datalake_powerbi_user_stage" {
  name = "svc-nrg-datalake-powerbi-stage"
}

module "nrg_datalake_powerbi_role_stage" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_stage
  }

  role_name        = "svc-nrg-datalake-powerbi-stage"
  role_description = "Cross-account Role for PowerBI for NRG Datalake Stage"

  trusted_arns = [aws_iam_user.nrg_datalake_powerbi_user_stage.arn]
  policy_type  = local.policy_type
  inline_policies = {
    NRG_Datalake_Stage_S3_Read_Write  = data.aws_iam_policy_document.nrg_datalake_stage_powerbi_s3_access.json
    NRG_Datalake_Stage_Powerbi_Deploy = data.aws_iam_policy_document.nrg_datalake_stage_powerbi_deploy_access.json
  }
}

resource "aws_iam_user_policy" "nrg_datalake_stage_powerbi_assume_role_policy" {
  user = aws_iam_user.nrg_datalake_powerbi_user_stage.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_datalake_powerbi_role_stage.role_arn}"
        ]
      }
    }
  POLICY
}