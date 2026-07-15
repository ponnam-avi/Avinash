data "aws_iam_policy_document" "ne_retail_stage_s3_access" {
  version = "2012-10-17"

  statement {
    sid       = "S3ReadWriteObject"
    effect    = "Allow"
    actions   = local.s3_read_write_actions
    resources = formatlist("%s/*", local.svc_acct_ne_retail_stage_all_buckets)

  }

  statement {
    sid    = "S3ManageBucket"
    effect = "Allow"
    actions = concat(
      local.s3_manage_bucket_actions
    )
    resources = local.svc_acct_ne_retail_stage_all_buckets
  }

}

data "aws_iam_policy_document" "ne_retail_stage_beanstalk_access" {
  version = "2012-10-17"

  statement {
    sid     = "BeanStalkGeneralPerm"
    effect  = "Allow"
    actions = local.elasticbeanstalk_general_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "BeanStalkEnvironmentPerm"
    effect  = "Allow"
    actions = local.elasticbeanstalk_env_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "AllNonResourceCalls"
    effect  = "Allow"
    actions = local.elasticbeanstalk_allnonresourcecalls_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "ElasticLoadBalancerFullAccess"
    effect  = "Allow"
    actions = local.elastic_loadbalancing_full_access
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "AutoScalingFullAccess"
    effect  = "Allow"
    actions = local.autoscaling_full_access
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "CloudFormationFullAccess"
    effect  = "Allow"
    actions = local.cloudformation_full_access
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "CloudWatchFullAccess"
    effect  = "Allow"
    actions = local.cloudwatch_full_access
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "CloudWatchLogManageAccess"
    effect  = "Allow"
    actions = local.cloudwatch_logs_manage_access
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "EC2ReadOnlyAccess"
    effect  = "Allow"
    actions = local.ec2_read_actions
    resources = [
      "*"
    ]
  }

}

resource "aws_iam_user" "svc_nrg_devops_cloud_ne_retail_stage" {
  name = "svc-nrg-devops-cloud-ne-retail-stage"
}

module "nrg_devops_cloud_ne_retail_role_stage" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.ne_retail_stage
  }

  role_name        = "nrg_devops_cloud_ne_retail_stage"
  role_description = "Cross-account Role for devops for NRG NE Retail stage"

  trusted_arns = [aws_iam_user.svc_nrg_devops_cloud_ne_retail_stage.arn]
  policy_type  = local.policy_type
  inline_policies = {
    NRG_NE_Retail_stage_S3_Read_Write        = data.aws_iam_policy_document.ne_retail_stage_s3_access.json
    NRG_NE_Retail_stage_Beanstalk_Deploy     = data.aws_iam_policy_document.ne_retail_stage_beanstalk_access.json
    NRG_NE_Retail_stage_SNS_Beanstalk_Deploy = data.aws_iam_policy_document.sns_manage_base_policy.json
  }
}

resource "aws_iam_user_policy" "nrg_devops_cloud_ne_retail_stage_assume_role_policy" {
  user = aws_iam_user.svc_nrg_devops_cloud_ne_retail_stage.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_devops_cloud_ne_retail_role_stage.role_arn}"
        ]
      }
    }
  POLICY
}