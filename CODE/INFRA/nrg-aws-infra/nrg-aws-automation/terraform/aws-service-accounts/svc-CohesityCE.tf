

data "aws_iam_policy_document" "nrg_archive_cohesity_access" {
  version = "2012-10-17"

  statement {
    sid     = "cohesityactions"
    effect  = "Allow"
    actions = local.cohesity_actions
    resources = [
      "*"
    ]
  }
}

resource "aws_iam_user" "nrg_archive_cohesity_user" {
  name = "svc-CohesityCE"
}

module "nrg_archive_cohesity_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_archive
  }

  role_name        = "NRG-CohesityCE"
  role_description = "Cross-account Role for Cohesity in nrg-archive account"

  trusted_arns = [aws_iam_user.nrg_archive_cohesity_user.arn]
  policy_type  = local.policy_type
  inline_policies = {
    COHESITY_ADMIN = data.aws_iam_policy_document.nrg_archive_cohesity_access.json
  }
}

resource "aws_iam_user_policy" "nrg_archive_cohesity_assume_role_policy" {
  user = aws_iam_user.nrg_archive_cohesity_user.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_archive_cohesity_role.role_arn}"
        ]
      }
    }
  POLICY
}
