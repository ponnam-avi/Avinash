####################
# Create IAM Policy Document for s3 Logs Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "s3_logs_policy_doc" {
  statement {
    sid     = "Access-to-specific-VPCE-only"
    effect  = "Allow"
    actions = ["s3:GetObject"]
    resources = [
      "${aws_s3_bucket.nrg_prod_aem_logs.arn}/*"
    ]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }
}

####################
# Create IAM Policy Document for ec2 Instances to Write Logs to CloudWatch
####################
data "aws_iam_policy_document" "nrg_aem_ec2_cloudwatch_access" {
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
# Create IAM Policy Document for ec2 Instances to Create Route53 Record
####################
data "aws_iam_policy_document" "nrg_aem_ec2_route53_access" {
  statement {
    sid     = "Route53list"
    effect  = "Allow"
    actions = local.route53_read_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "ManageRoute53"
    effect  = "Allow"
    actions = local.route53_manage_actions
    resources = [
      "arn:aws:route53:::hostedzone/${data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_prod_private_zone_id}"
    ]
  }
}

####################
# Create IAM Policy Document for ec2 Instances to Create tags
####################
data "aws_iam_policy_document" "nrg_aem_ec2_manage_tags_access" {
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
      "arn:aws:ec2:*:${local.aws_account_id.nrg_prod}:instance/*",
      "arn:aws:ec2:*::image/*",
      "arn:aws:ec2:*:${local.aws_account_id.nrg_prod}:volume/*",
      "arn:aws:ec2:*::snapshot/*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_mb_aem_iam_passrole_access" {
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      module.aem_ec2_iam_role_prod.role_arn
    ]
  }
}

data "aws_iam_policy_document" "nrg_mb_aem_iam_passrole_backup_access_doc" { 
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccessForBackup"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      aws_iam_role.mb_aem_aws_backup_role.arn
    ]
  }
}

data "aws_iam_policy_document" "nrg_mb_aem_ec2_role_sns_access" {
  version = "2012-10-17"

  statement {
    sid     = "snsTopicRoles"
    effect  = "Allow"
    actions = local.sns_topic_actions
    resources = [
      "arn:aws:sns:${local.aws_region}:${local.aws_account_id.nrg_prod}:*"
    ]
  }
}

# Create IAM Policy Document for ec2 Instances to Create tags
####################
data "aws_iam_policy_document" "nrg_aem_backup_read_access" {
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
# Create IAM Policy Document for ec2 Instances to Create tags
####################
data "aws_iam_policy_document" "nrg_aem_backup_bucket_policy" {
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
      "arn:aws:ec2:*:${local.aws_account_id.nrg_prod}:instance/*",
      "arn:aws:ec2:*:${local.aws_account_id.nrg_prod}:volume/*",
      "arn:aws:ec2:*::snapshot/*"
    ]
  }
}

####################
# Create IAM Policy Document for Lambda to access AutoScaleGroup LifeCycle Hooks used to manage DNS for instances created in ASG
####################
data "aws_iam_policy_document" "nrg_aem_autoscalegroup_lifecycle_access" {
  statement {
    sid     = "LogAutoScalingEvent"
    effect  = "Allow"
    actions = local.autoscalegroup_lifecycle_actions
    resources = [
    "arn:aws:autoscaling:*:${local.aws_account_id.nrg_prod}:autoScalingGroup:*:autoScalingGroupName/${aws_autoscaling_group.nrg_aem_mb_utility_server_asg.name}"]
  }
}

####################
# Create IAM Policy Document for ec2 IAM Role for ADO Build Agent to access AutoScaleGroup to manage for deployments
####################
data "aws_iam_policy_document" "nrg_aem_mb_autoscalegroup_manage_access" {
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
      "arn:aws:autoscaling:*:${local.aws_account_id.nrg_prod}:autoScalingGroup:*:autoScalingGroupName/${aws_autoscaling_group.nrg_aem_mb_author_dispatcher_asg.name}",
      "arn:aws:autoscaling:*:${local.aws_account_id.nrg_prod}:autoScalingGroup:*:autoScalingGroupName/${aws_autoscaling_group.nrg_aem_mb_www1_dispatcher_asg.name}",
      "arn:aws:autoscaling:*:${local.aws_account_id.nrg_prod}:autoScalingGroup:*:autoScalingGroupName/${aws_autoscaling_group.nrg_aem_mb_www2_dispatcher_asg.name}",
	    "arn:aws:autoscaling:*:${local.aws_account_id.nrg_prod}:autoScalingGroup:*:autoScalingGroupName/${aws_autoscaling_group.nrg_aem_mb_www3_dispatcher_asg.name}",
      "arn:aws:autoscaling:*:${local.aws_account_id.nrg_prod}:autoScalingGroup:*:autoScalingGroupName/${aws_autoscaling_group.nrg_aem_mb_www4_dispatcher_asg.name}",
      "arn:aws:autoscaling:*:${local.aws_account_id.nrg_prod}:autoScalingGroup:*:autoScalingGroupName/${aws_autoscaling_group.nrg_aem_mb_prelive_www1_dispatcher_asg.name}",
      "arn:aws:autoscaling:*:${local.aws_account_id.nrg_prod}:autoScalingGroup:*:autoScalingGroupName/${aws_autoscaling_group.nrg_aem_mb_prelive_www2_dispatcher_asg.name}"
    ]
  }
}

####################
# Create IAM Policy Document for Secrets Manager Resource Policy for NRG AEM Licenses
#
# Note: Terraform needs access to read the NRG AEM License Secrets in order to set cloud-init
#
####################
data "aws_iam_policy_document" "nrg_prod_aem_license_secret_policy" {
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
        "arn:aws:sts::${local.aws_account_id.nrg_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"
      ]
    }
  }
}

data "aws_iam_policy_document" "aem_mb_custom_header_secret_policy" {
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
        "arn:aws:sts::${local.aws_account_id.nrg_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"
      ]
    }
  }
}

#####################
# Create IAM Policy Document for NRG Prod AEM s3 Site Static Assets Bucket VPC Endpoint Access
#####################
data "aws_iam_policy_document" "s3_static_assets_policy_doc" {
  statement {
    sid = "s3StaticAssetsReadAccess"

    actions = local.s3_read_actions

    resources = [
      "${aws_s3_bucket.nrg_prod_static_assets.arn}/*",      
    ]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }
}

#####################
# Create IAM Policy Document for NRG Prod AEM s3 Site Static Assets Bucket VPC Endpoint Access
#####################
data "aws_iam_policy_document" "s3_aem_backups_policy_doc" {
  statement {
    sid = "s3AEMBackupsReadAccess"

    actions = local.s3_read_actions

    resources = [
      "${aws_s3_bucket.nrg_prod_aem_backups.arn}/*",
    ]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }
}

####################
# Create Project specific IAM Policy Document for NRG Prod AEM s3 buckets (SAM, static assets, AEM Backups)
####################
data "aws_iam_policy_document" "nrg_aem_prod_s3_bucket_policy" {
  statement {
    sid = "s3BucketsReadAccess"

    actions = concat(
      local.s3_read_actions,
      local.s3_list_bucket,
      local.s3_write_actions
    )

    resources = [
      "${aws_s3_bucket.nrg_prod_static_assets.arn}/*",
      "${aws_s3_bucket.nrg_prod_aem_backups.arn}/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.s3_sam_bucket_id}/${local.s3_aem_mb_path}/*"
    ]

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }

  statement {
    sid = "s3BucketsListBucket"

    actions = local.s3_list_bucket

    resources = [
      "${aws_s3_bucket.nrg_prod_static_assets.arn}*",
      "${aws_s3_bucket.nrg_prod_aem_backups.arn}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.s3_sam_bucket_id}*"
    ]

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }
}

####################
# Create IAM Policy Document for NRG Dev Ops Bucket to allow access from lambda_at_edge_execution_role  
####################
data "aws_iam_policy_document" "s3_ops_assets_policy_doc" {
  statement {
    sid = "s3OpsAssetsReadAccess"

    actions = local.s3_read_actions

    resources = [
      "${aws_s3_bucket.nrg_prod_digital_ops_assets.arn}/*",
    ]

    principals {
      type        = "AWS"
      identifiers = [module.aem_lambda_at_edge_execution_role_prod.role_arn]
    }
  }
  statement {
    sid = "AllowCloudFrontServicePrincipalForNrgProtectsPrelive"

    actions = local.s3_getobject_actions

    resources = [
      "${aws_s3_bucket.nrg_prod_digital_ops_assets.arn}/${local.s3_nrgprotects_ops_config_folder_prelive}/*",
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.nrg_aem_nrgprotects_prelive_www_cloudfront.cloudfront_distribution_arn]  
    }
  }
  statement {
    sid = "AllowCloudFrontServicePrincipalForNrgProtectsProd"

    actions = local.s3_getobject_actions

    resources = [
      "${aws_s3_bucket.nrg_prod_digital_ops_assets.arn}/${local.s3_nrgprotects_ops_config_folder_prod}/*",
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.nrg_aem_nrgprotects_www_cloudfront.cloudfront_distribution_arn]  
    }
  }
  statement {
    sid = "AllowCloudFrontServicePrincipalForGmePrelive"

    actions = local.s3_getobject_actions

    resources = [
        "${aws_s3_bucket.nrg_prod_digital_ops_assets.arn}/${local.s3_gme_ops_config_folder_prelive}/*",
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.nrg_aem_gme_prelive_www_cloudfront.cloudfront_distribution_arn]  
    }
  }
  statement {
    sid = "AllowCloudFrontServicePrincipalForGmeProd"

    actions = local.s3_getobject_actions

    resources = [
        "${aws_s3_bucket.nrg_prod_digital_ops_assets.arn}/${local.s3_gme_ops_config_folder_prod}/*",
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.nrg_aem_gme_www_cloudfront.cloudfront_distribution_arn]  
    }
  }
  statement {
    sid = "AllowCloudFrontServicePrincipalForNrgStormCenterPrelive"

    actions = local.s3_getobject_actions

    resources = [
        "${aws_s3_bucket.nrg_prod_digital_ops_assets.arn}/${local.s3_nrgstormcenter_ops_config_folder_prelive}/*",     
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.nrg_aem_nrgstormcenter_prelive_www_cloudfront.cloudfront_distribution_arn]  
    }
  }
  statement {
    sid = "AllowCloudFrontServicePrincipalForNrgStormCenterProd"

    actions = local.s3_getobject_actions

    resources = [        
	"${aws_s3_bucket.nrg_prod_digital_ops_assets.arn}/${local.s3_nrgstormcenter_ops_config_folder_prod}/*"
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.nrg_aem_nrgstormcenter_www_cloudfront.cloudfront_distribution_arn]  
    }
  }
  statement {
    sid = "AllowCloudFrontServicePrincipalForMicrositesPrelive"

    actions = local.s3_getobject_actions

    resources = [
        "${aws_s3_bucket.nrg_prod_digital_ops_assets.arn}/${local.s3_microsites_ops_config_folder_prelive}/*",
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.nrg_aem_microsites_prelive_www_cloudfront.cloudfront_distribution_arn]  
    }
  }
  statement {
    sid = "AllowCloudFrontServicePrincipalForMicrositesProd"

    actions = local.s3_getobject_actions

    resources = [
        "${aws_s3_bucket.nrg_prod_digital_ops_assets.arn}/${local.s3_microsites_ops_config_folder_prod}/*",
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.nrg_aem_microsites_www_cloudfront.cloudfront_distribution_arn]  
    }
  }

   statement {
    sid = "AllowCloudFrontServicePrincipalForDptx"
    

    actions = local.s3_getobject_actions

    resources = [
      "${aws_s3_bucket.nrg_prod_digital_ops_assets.arn}/${local.s3_dptx_ops_config_folder_prelive}/*"
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.nrg_aem_dptx_prelive_www_cloudfront.cloudfront_distribution_arn]  
    }
  }
  statement {
    sid = "AllowCloudFrontServicePrincipalForDptxProd"
    

    actions = local.s3_getobject_actions

    resources = [
      "${aws_s3_bucket.nrg_prod_digital_ops_assets.arn}/${local.s3_dptx_ops_config_folder_prod}/*"
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.nrg_aem_dptx_www_cloudfront.cloudfront_distribution_arn]  
    }
  }
  statement {
    sid = "AllowCloudFrontServicePrincipalForNrgAssetsPrelive"
    

    actions = local.s3_getobject_actions

    resources = [
      "${aws_s3_bucket.nrg_prod_digital_ops_assets.arn}/${local.s3_nrgassets_ops_config_folder_prelive}/*"
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.nrg_aem_nrgassets_prelive_cloudfront.cloudfront_distribution_arn]  
    }
  }
  statement {
    sid = "AllowCloudFrontServicePrincipalForXoomProd"
    

    actions = local.s3_getobject_actions

    resources = [
      "${aws_s3_bucket.nrg_prod_digital_ops_assets.arn}/${local.s3_xoom_ops_config_folder_prod}/*"
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.nrg_aem_xoom_content_cloudfront.cloudfront_distribution_arn]  
    }
  }  
   statement {
    sid = "AllowCloudFrontServicePrincipalForXoomPrelive"
    

    actions = local.s3_getobject_actions

    resources = [
      "${aws_s3_bucket.nrg_prod_digital_ops_assets.arn}/${local.s3_xoom_ops_config_folder_prelive}/*"
    ]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.nrg_aem_xoom_prelive_content_cloudfront.cloudfront_distribution_arn]  
    }
  }  
}  