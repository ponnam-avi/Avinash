 
####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "dynamodb_access_policy_dev" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBReadRoles"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_dev}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_dev}:table/Enrollment*"
    ]
  }
}

####################
# Setup ADO Service Account for Dev Environment
####################

resource "aws_iam_user" "nrg_digital_onprem_user_dev" {    
  name = "app-svc-acct-nrg-digital-onprem-dev"
}


module "terraform_cloud_nrg_digital_onprem_user_role_reliant_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.reliant_dev
  }
  role_name        = "app-svc-nrg-digital-onprem-user-role-dev"
  role_description = "Cross-account Role for onprem user"
  trusted_arns         = [aws_iam_user.nrg_digital_onprem_user_dev.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    dynamodb_policy = data.aws_iam_policy_document.dynamodb_access_policy_dev.json
  }
}

module "terraform_cloud_nrg_digital_onprem_user_role_nrg_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_dev
  }
  role_name        = "app-svc-nrg-digital-onprem-user-role-dev"
  role_description = "Cross-account Role for onprem user"
  trusted_arns         = [aws_iam_user.nrg_digital_onprem_user_dev.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    dynamodb_policy = data.aws_iam_policy_document.dynamodb_access_policy_dev.json
  }
}

resource "aws_iam_user_policy" "nrg_digital_onprem_user_assume_role_policy_dev" {
  user = aws_iam_user.nrg_digital_onprem_user_dev.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
           "${module.terraform_cloud_nrg_digital_onprem_user_role_reliant_dev.role_arn}",
           "${module.terraform_cloud_nrg_digital_onprem_user_role_nrg_dev.role_arn}"
        ]
      }
    }
  POLICY
}