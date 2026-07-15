####################
# Create Backup Vault to store the backups
####################
resource "aws_backup_vault" "retail_solar_backup_vault" {
  name        = "${local.common_name_prefix}-backup-vault"
  kms_key_arn = aws_kms_key.solar_retail_kms_key.arn 

  tags = merge(local.common_tags,{
      Name           = "${local.common_name_prefix}-backup-vault"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-backup-vault"
  })
}

####################
# Roles & Policies for the backup
####################
data "aws_iam_policy_document" "aws_backup_policy_doc" {
  statement {
    actions = ["sts:AssumeRole"]
    effect  = "Allow"
    principals {
      type        = "Service"
      identifiers = ["backup.amazonaws.com"]
    }
  }
  version = "2012-10-17"
}

resource "aws_iam_role" "retail_solar_aws_backup_role" {
  name = "${local.common_name_prefix}-backup-role"
  assume_role_policy = data.aws_iam_policy_document.aws_backup_policy_doc.json
  tags = merge(local.common_tags,{
      Name           = "${local.common_name_prefix}-backup-role"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-backup-role"
  })
}

data "aws_iam_policy" "aws_backup_policy" {
  name = local.aws_backup_policy_name
}

resource "aws_iam_role_policy_attachment" "ebs_aws_backup_service_role" {
  policy_arn = data.aws_iam_policy.aws_backup_policy.arn
  role       = aws_iam_role.retail_solar_aws_backup_role.name
}

####################
# Create Backup plan for Solar SQL Instance
####################
resource "aws_backup_plan" "retail_solar_sql_backup_plan" {
  name = "${local.common_name_prefix}-solar-sql-backup-plan"
  rule {
      rule_name         = "${local.common_name_prefix}-solar-sql-nightly-backup"
      target_vault_name = aws_backup_vault.retail_solar_backup_vault.name
      schedule          = local.solar_sql_server_backup_schedule
      start_window      = 60
      completion_window = 180
      lifecycle {
        delete_after       = local.retail_solar_backup_retention_days
      }
  }
  tags = merge(local.common_tags,{
    Name           = "${local.common_name_prefix}-solar-sql-backup-plan"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solar-sql-backup-plan"
  })
}

####################
# Create Backup plan for Greenco Report Instance 
####################
resource "aws_backup_plan" "greenco_report_backup_plan" {
  name = "${local.common_name_prefix}-greenco-report-backup-plan"
  rule {
      rule_name         = "${local.common_name_prefix}-greenco-report-nightly-backup"
      target_vault_name = aws_backup_vault.retail_solar_backup_vault.name
      schedule          = local.greenco_report_backup_schedule
      start_window      = 60
      completion_window = 180
      lifecycle {
        delete_after       = local.retail_solar_backup_retention_days
      }
  }
  tags = merge(local.common_tags,{
    Name           = "${local.common_name_prefix}-greenco-report-backup-plan"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-greenco-report-backup-plan"
  })
}

####################
# Create Backup plan for S3 buckets
####################
# resource "aws_backup_plan" "retail_solar_s3_backup_plan" {
#   name = "${local.common_name_prefix}-s3-backup-plan"
#   rule {
#       rule_name         = "${local.common_name_prefix}-s3-continuous-backup"
#       target_vault_name = aws_backup_vault.retail_solar_backup_vault.name
#       schedule          = local.retail_solar_s3_backup_schedule
#       enable_continuous_backup = true
#       lifecycle {
#         delete_after       = local.retail_solar_backup_retention_days
#       }
#   }
#   tags = merge(local.common_tags,{
#     Name           = "${local.common_name_prefix}-s3-backup-plan"
#     OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-backup-plan"
#   })
# }

# ####################
# # Roles & Policies for S3 backup
# ####################
# data "aws_iam_policy" "s3_backup_policy" {
#   name = local.aws_s3_backup_policy_name
# }

# resource "aws_iam_role_policy_attachment" "s3_aws_backup_service_role" {
#   policy_arn = data.aws_iam_policy.s3_backup_policy.arn
#   role       = aws_iam_role.retail_solar_aws_backup_role.name
# }

####################
# Assign S3 buckets for the backup
####################
# resource "aws_backup_selection" "s3_backup_selection" {
#     iam_role_arn = aws_iam_role.retail_solar_aws_backup_role.arn
#     name         = "${local.common_name_prefix}-s3-selection"
#     plan_id      = aws_backup_plan.retail_solar_s3_backup_plan.id

#     resources = [aws_s3_bucket.nrg_dev_static_assets.arn]
# }

####################
# SNS notifications for the backup jobs
####################
resource "aws_sns_topic" "retail_solar_backup_job_updates" {
  name = "${local.common_name_prefix}-backup-updates-topic"
}

resource "aws_sns_topic_policy" "retail_solar_backup_job_updates" {
  arn = aws_sns_topic.retail_solar_backup_job_updates.arn
  policy = data.aws_iam_policy_document.retail_solar_backup_job_updates_sns_policy_doc.json
}

data "aws_iam_policy_document" "retail_solar_backup_job_updates_sns_policy_doc" {
  version = "2012-10-17"
  statement {
    sid    = "SNSAccessToBackup"
    effect = "Allow"
    actions = [
      "sns:Publish"
    ]
    resources = ["${aws_sns_topic.retail_solar_backup_job_updates.arn}"]
    principals {
      type        = "Service"
      identifiers = ["backup.amazonaws.com"]
    }
  }
}

resource "aws_backup_vault_notifications" "retail_solar_backup_job_updates" {
  backup_vault_name   = aws_backup_vault.retail_solar_backup_vault.name
  sns_topic_arn       = aws_sns_topic.retail_solar_backup_job_updates.arn
  backup_vault_events = local.backup_vault_events
}

resource "aws_sns_topic_subscription" "retail_solar_backup_job_updates" {
  for_each  = toset(local.retail_solar_backup_notifications_emails)
  topic_arn = "${aws_sns_topic.retail_solar_backup_job_updates.arn}"
  protocol  = "email"
  endpoint  = each.value
  filter_policy = jsonencode({
    "State": [
      {
        "anything-but": "COMPLETED"
      }
    ]
  })
}