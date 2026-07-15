data "aws_iam_policy_document" "nrg_shared_infra_co_modeling_prod_access" {
  version = "2012-10-17"

  statement {
    sid    = "ec2Access"
    effect = "Allow"
    actions = [
      "ec2:*"
    ]
    resources = [
      "*"
    ]
  }

}

resource "aws_iam_user" "nrg_shared_infra_co_modeling_prod" {
  name = "svc-nrg-shared-infra-co-modeling-prod"
}

module "nrg_shared_infra_co_modeling_role_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_shared_infra_prod
  }

  role_name        = "svc-nrg-shared-infra-co-modeling-prod"
  role_description = "Cross-account Role for hdm-verint Ingestion for NRG Shared Infra Prod"

  trusted_arns         = [aws_iam_user.nrg_shared_infra_co_modeling_prod.arn]
  policy_type          = local.policy_type
  managed_policy_names = ["ReadOnlyAccess"]
  inline_policies = {
    EC2_Access = data.aws_iam_policy_document.nrg_shared_infra_co_modeling_prod_access.json
  }
}

resource "aws_iam_user_policy" "nrg_shared_infra_prod_co_modeling_assume_role_policy" {
  user = aws_iam_user.nrg_shared_infra_co_modeling_prod.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_shared_infra_co_modeling_role_prod.role_arn}"
        ]
      }
    }
  POLICY
}
