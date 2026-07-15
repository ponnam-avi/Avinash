 
####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "dynamodb_access_policy_prelive" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBReadRoles"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_prelive}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_prelive}:table/Enrollment*"
    ]
  }
}

####################
# Setup ADO Service Account for prelive Environment
####################

resource "aws_iam_user" "nrg_digital_onprem_user_prelive" {    
  name = "app-svc-acct-nrg-digital-onprem-prelive"
}

module "terraform_cloud_nrg_digital_onprem_user_role_reliant_prelive" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.reliant_prelive
  }

  role_name        = "app-svc-nrg-digital-onprem-user-role-prelive"
  role_description = "Cross-account Role for onprem user"

  trusted_arns         = [aws_iam_user.nrg_digital_onprem_user_prelive.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    dynamodb_policy = data.aws_iam_policy_document.dynamodb_access_policy_prelive.json
  }
} 

module "terraform_cloud_nrg_digital_onprem_user_role_nrg_prelive" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_prelive
  }

  role_name        = "app-svc-nrg-digital-onprem-user-role-prelive"
  role_description = "Cross-account Role for onprem user"

  trusted_arns         = [aws_iam_user.nrg_digital_onprem_user_prelive.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    dynamodb_policy = data.aws_iam_policy_document.dynamodb_access_policy_prelive.json
  }
}

resource "aws_iam_user_policy" "nrg_digital_onprem_user_assume_role_policy_prelive" {
  user = aws_iam_user.nrg_digital_onprem_user_prelive.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_digital_onprem_user_role_reliant_prelive.role_arn}",
          "${module.terraform_cloud_nrg_digital_onprem_user_role_nrg_prelive.role_arn}"
        ]
      }
    }
  POLICY
}