####################
# Create policy documents for DE account Application Runtime Access
# Used in role: svc-de-rds-execution-role-dev
####################
data "aws_iam_policy_document" "de_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerRead"
    effect  = "Allow"
    actions = local.secrets_manager_read_actions
    resources = [
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.de}:secret:secrets/kv/de/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.de}:secret:secrets/kv/app/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.de}:secret:secrets/kv/admin-creds-*"
    ]
  }
}

data "aws_iam_policy_document" "de_dynamo_db_read_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBRead"
    effect  = "Allow"
    actions = local.dynamo_db_basic_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de}:table/CognitoTxUser",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de}:table/OAM*"
    ]
  }

  statement {
    sid     = "DynamoDBList"
    effect  = "Allow"
    actions = local.dynamo_db_list_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de}:table/*"
    ]
  }
  
}

####################
# Create Project specific IAM Policy Document for DE Dev Fireengine s3 buckets (SAM assets)
####################
data "aws_iam_policy_document" "de_fireengine_s3_bucket_policy" {
  statement {
    sid = "s3BucketsReadAccess"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions,
      local.s3_listbucket_actions
    )

    resources = [
      "arn:aws:s3:::${module.de_application.s3_sam_bucket_id}/${local.s3_fireengine_config_path}/*"
    ]
  }
  statement {
    sid = "s3BucketsListBucket"

    actions = local.s3_listbucket_actions
 
    resources = [
      "arn:aws:s3:::${module.de_application.s3_sam_bucket_id}*"
    ]
  }
}
####################
# Create Project specific IAM Policy Document for DE Dev Fireengine cloudwatch log access
####################
data "aws_iam_policy_document" "de_fireengine_ec2_cloudwatch_access" {
  statement {
    sid     = "ec2CloudWatchAccess"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      "*"
    ]
  }
}
####################
# Create IAM Policy Document for log Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "de_log_bucket_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"
    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )
    resources = [
      "arn:aws:s3:::${module.de_application.s3_logs_bucket_id}/*"
    ]
    principals {
      type        = "*"
      identifiers = ["*"]
    }
    
    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [module.de_application.s3_vpc_gateway_endpoint_id]
    }
  }
}
resource "aws_s3_bucket_policy" "s3_logs_policy" {
  bucket = module.de_application.s3_logs_bucket_id
  policy = data.aws_iam_policy_document.de_log_bucket_policy_doc.json
}

#########################
# Create policy documents for codedeploy role
#########################
data "aws_iam_policy_document" "codedeploy_policy" {
  version     = "2012-10-17"
  statement {
    sid     = "CodedeployActions"
    effect  = "Allow"
    actions = local.codedeploy_actions
    resources = ["*"]
  }  
}
####################
# Create IAM Policy Document for Secrets Manager Resource Policy for Image-Builder api tokens
#
# Note: Terraform needs access to read the Image-Builder Secrets in order to set cloud-init
#
####################
data "aws_iam_policy_document" "nrg_shared_tooling_digital_image_builder_secret_policy" {
  version = "2012-10-17"

  statement {
    sid    = "TerraformCloudUserAccess"
    effect = "Allow"
    actions = [
      "secretsmanager:DescribeSecret",
      "secretsmanager:GetResourcePolicy",
      "secretsmanager:GetSecretValue"
    ]
    resources = [
      "*"
    ]
    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:sts::${local.aws_account_id.de}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_dev_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name_dev}"
      ]
    }
  }
}