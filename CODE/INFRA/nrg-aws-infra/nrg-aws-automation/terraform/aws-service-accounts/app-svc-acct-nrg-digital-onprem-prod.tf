 
####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "dynamodb_access_policy_prod" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBReadRoles"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_prod}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_prod}:table/Enrollment*"
    ]
  }
}

####################
# Setup ADO Service Account for Prod Environment
####################

resource "aws_iam_user" "nrg_digital_onprem_user_prod" {    
  name = "app-svc-acct-nrg-digital-onprem-prod"
}

module "terraform_cloud_nrg_digital_onprem_user_role_reliant_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.reliant_prod
  }

  role_name        = "app-svc-nrg-digital-onprem-user-role-prod"
  role_description = "Cross-account Role for onprem user"

  trusted_arns         = [aws_iam_user.nrg_digital_onprem_user_prod.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    dynamodb_policy = data.aws_iam_policy_document.dynamodb_access_policy_prod.json
  }
} 

module "terraform_cloud_nrg_digital_onprem_user_role_nrg_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_prod
  }

  role_name        = "app-svc-nrg-digital-onprem-user-role-prod"
  role_description = "Cross-account Role for onprem user"

  trusted_arns         = [aws_iam_user.nrg_digital_onprem_user_prod.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    dynamodb_policy = data.aws_iam_policy_document.dynamodb_access_policy_prod.json
  }
} 


resource "aws_iam_user_policy" "nrg_digital_onprem_user_assume_role_policy_prod" {
  user = aws_iam_user.nrg_digital_onprem_user_prod.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_digital_onprem_user_role_reliant_prod.role_arn}",
          "${module.terraform_cloud_nrg_digital_onprem_user_role_nrg_prod.role_arn}"
        ]
      }
    }
  POLICY
}