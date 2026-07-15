####################
# Create policy documents for Retail Solar Application Runtime Access
# Used in role: svc-retail-solar-ec2-iam-role-dev
####################
# data "aws_iam_policy_document" "solar_retail_secrets_manager_access" {
#   version = "2012-10-17"

#   statement {
#     sid     = "AllowGetSecretValue"
#     effect  = "Allow"
#     actions = ["secretsmanager:GetSecretValue"]
#     resources = [
#       data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_ad_service_account_secret_arn
#     ]
#   }
# }

# data "aws_iam_policy_document" "solar_retail_kms_access" {
#   version = "2012-10-17"

#   statement {
#     sid     = "AllowKMSDecrypt"
#     effect  = "Allow"
#     actions = ["kms:Decrypt"]
#     resources = [
#       data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_kms_shared_key_arn
#     ]
#   }
# }


####################
# Create IAM Policy Document for ec2 Instances to Write Logs to CloudWatch
####################
data "aws_iam_policy_document" "solar_retail_ec2_cloudwatch_access" {
  statement {
    sid = "ec2CloudWatchAccess"

    effect = "Allow"

    actions = local.cloudwatch_log_write_actions
    resources = [
      "*"
    ]
  }
}

# ####################
# # Create IAM Policy Document for ec2 Instances to Create Route53 Record
# ####################
# data "aws_iam_policy_document" "solar_retail_ec2_route53_access" {
#   statement {
#     sid     = "Route53list"
#     effect  = "Allow"
#     actions = local.route53_read_actions
#     resources = [
#       "*"
#     ]
#   }

#   statement {
#     sid     = "ManageRoute53"
#     effect  = "Allow"
#     actions = local.route53_manage_actions
#     resources = [
#       "arn:aws:route53:::hostedzone/${data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_dev_private_zone_id}"
#     ]
#   }
# }

####################
# Create IAM Policy Document for Accessing ec2
####################
data "aws_iam_policy_document" "solar_retail_ec2_access" {
  version = "2012-10-17"

  statement {
    sid     = "AllowEC2Read"
    effect  = "Allow"
    actions = local.ec2_read_actions
    resources = [
      "*"
    ]
  }
}

####################
# Create IAM Policy Document for ec2 Instances to Create tags
####################
data "aws_iam_policy_document" "solar_retail_ec2_manage_tags_access" {
  statement {
    sid     = "ec2ListAccess"
    effect  = "Allow"
    actions = local.ec2_read_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "ec2ManageAccess"
    effect  = "Allow"
    actions = local.ec2_manage_actions
    resources = [
      "arn:aws:ec2:*::image/*",
      "arn:aws:ec2:*:${local.aws_account_id.nrg_retail_solar_dev}:instance/*",
      "arn:aws:ec2:*:${local.aws_account_id.nrg_retail_solar_dev}:volume/*",
      "arn:aws:ec2:*::snapshot/*",
    ]
  }
}


data "aws_iam_policy_document" "solar_retail_iam_passrole_access" {
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      module.solar_ec2_iam_role_dev.role_arn
    ]
  }
}

data "aws_iam_policy_document" "solar_retail_iam_passrole_backup_access_doc" { 
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccessForBackup"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      aws_iam_role.retail_solar_aws_backup_role.arn
    ]
  }
}

data "aws_iam_policy_document" "solar_retail_ec2_role_sns_access" {
  version = "2012-10-17"

  statement {
    sid     = "snsTopicRoles"
    effect  = "Allow"
    actions = local.sns_topic_actions
    resources = [
      "arn:aws:sns:${local.aws_region}:${local.aws_account_id.nrg_retail_solar_dev}:*"
    ]
  }
}

####################
# Create IAM Policy Document for ec2 Instances to Create tags
####################
data "aws_iam_policy_document" "solar_retail_backup_read_access" {
  statement {
    sid     = "backupListAccess"
    effect  = "Allow"
    actions = local.backup_manage_actions
    resources = [
      "*"
    ]
  }
}


####################
# Create IAM Policy Document for ec2 IAM Role for ADO Build Agent to access AutoScaleGroup to manage for deployments
####################
data "aws_iam_policy_document" "solar_retail_autoscalegroup_manage_access" {
  statement {
    sid     = "ASGListAccess"
    effect  = "Allow"
    actions = local.autoscalegroup_read_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "ASGManageAccess"
    effect  = "Allow"
    actions = local.autoscalegroup_manage_actions
    resources = [
      "arn:aws:autoscaling:*:${local.aws_account_id.nrg_retail_solar_dev}:autoScalingGroup:*:autoScalingGroupName/${aws_autoscaling_group.nrg_solar_greenco_report_asg.name}",
      "arn:aws:autoscaling:*:${local.aws_account_id.nrg_retail_solar_dev}:autoScalingGroup:*:autoScalingGroupName/${aws_autoscaling_group.nrg_solar_sql_report_asg.name}"
    ]
  }
}


####################
# Create IAM Policy Document for AWS KMS policy to allow KMS IAM policies
#
# Note: Terraform cloud user roles in NRG Prod/Stage are added here in order to decrypt the AMI with the shared KMS
# 
# *** This applies only to Dev and is not to be duplicated in higher environments ***
#
####################
data "aws_iam_policy_document" "solar_retail_kms_main_policy" {
  version = "2012-10-17"

  statement {
    sid     = "KMSRoot"
    effect  = "Allow"
    actions = local.kms_full_access
    resources = [
      "*"
    ]
    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:iam::${local.aws_account_id.nrg_retail_solar_dev}:group/Admins"
      ]
    }
  }

  statement {
    sid     = "AllowTerraformAccessToManageKMSGrant"
    effect  = "Allow"
    actions = local.kms_full_access
    resources = [
      "*"
    ]
    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:sts::${local.aws_account_id.nrg_retail_solar_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"
      ]
    }
  }
}