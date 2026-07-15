####################
# Create Backup Vault to store the backups
####################
resource "aws_backup_vault" "mb_aem_backup_vault" {
  name        = "${local.common_name_prefix}-backup-vault"
  kms_key_arn = data.terraform_remote_state.nrg_aem_dev_workspace.outputs.aem_kms_arn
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

resource "aws_iam_role" "mb_aem_aws_backup_role" {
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
  role       = aws_iam_role.mb_aem_aws_backup_role.name
}

####################
# Create Backup plan for Author Instances
####################
resource "aws_backup_plan" "mb_aem_author_backup_plan" {
  name = "${local.common_name_prefix}-author-backup-plan"
  rule {
      rule_name         = "${local.common_name_prefix}-author-nightly-backup"
      target_vault_name = aws_backup_vault.mb_aem_backup_vault.name
      schedule          = local.aem_mb_author_backup_schedule
      start_window      = 60
      completion_window = 180
      lifecycle {
        delete_after       = local.aem_backup_retention_days
      }
  }
  tags = merge(local.common_tags,{
    Name           = "${local.common_name_prefix}-author-backup-plan"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-author-backup-plan"
  })
}

####################
# Assign Author instances for the backup
####################
/*resource "aws_backup_selection" "author_backup_selection" {
    iam_role_arn = aws_iam_role.mb_aem_aws_backup_role.arn
    name         = "${local.common_name_prefix}-author-selection"
    plan_id      = aws_backup_plan.mb_aem_author_backup_plan.id

    resources = [for i in data.aws_instance.mb_aem_author_instances_for_backup : i.arn]
}

data "aws_instance" "mb_aem_author_instances_for_backup" {
  count = length(data.aws_instances.mb_aem_author_instances_data.ids)
  instance_id = data.aws_instances.mb_aem_author_instances_data.ids[count.index]
}

data "aws_instances" "mb_aem_author_instances_data" {
  filter {
    name   = "tag:Name"
    values = local.aem_mb_author_instances_for_backup
  }
}*/

####################
# Create Backup plan for WWW Instances
####################
resource "aws_backup_plan" "mb_aem_www_backup_plan" {
  name = "${local.common_name_prefix}-www-backup-plan"
  rule {
      rule_name         = "${local.common_name_prefix}-www-nightly-backup"
      target_vault_name = aws_backup_vault.mb_aem_backup_vault.name
      schedule          = local.aem_mb_www_backup_schedule
      start_window      = 60
      completion_window = 180
      lifecycle {
        delete_after       = local.aem_backup_retention_days
      }
  }
  tags = merge(local.common_tags,{
    Name           = "${local.common_name_prefix}-www-backup-plan"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-www-backup-plan"
  })
}

####################
# Assign WWW instances for the backup
####################
/*resource "aws_backup_selection" "www_backup_selection" {
    iam_role_arn = aws_iam_role.mb_aem_aws_backup_role.arn
    name         = "${local.common_name_prefix}-www-selection"
    plan_id      = aws_backup_plan.mb_aem_www_backup_plan.id

    resources = [for i in data.aws_instance.mb_aem_www_instances_for_backup : i.arn]
}

data "aws_instance" "mb_aem_www_instances_for_backup" {
  count = length(data.aws_instances.mb_aem_www_instances_data.ids)
  instance_id = data.aws_instances.mb_aem_www_instances_data.ids[count.index]
}

data "aws_instances" "mb_aem_www_instances_data" {
  filter {
    name   = "tag:Name"
    values = local.aem_mb_www_instances_for_backup
  }
}*/

####################
# Create Backup plan for S3 buckets
####################
resource "aws_backup_plan" "mb_aem_s3_backup_plan" {
  name = "${local.common_name_prefix}-s3-backup-plan"
  rule {
      rule_name         = "${local.common_name_prefix}-s3-continuous-backup"
      target_vault_name = aws_backup_vault.mb_aem_backup_vault.name
      schedule          = local.aem_mb_s3_backup_schedule
      enable_continuous_backup = true
      lifecycle {
        delete_after       = local.aem_backup_retention_days
      }
  }
  tags = merge(local.common_tags,{
    Name           = "${local.common_name_prefix}-s3-backup-plan"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-backup-plan"
  })
}

####################
# Roles & Policies for S3 backup
####################
data "aws_iam_policy" "s3_backup_policy" {
  name = local.aws_s3_backup_policy_name
}

resource "aws_iam_role_policy_attachment" "s3_aws_backup_service_role" {
  policy_arn = data.aws_iam_policy.s3_backup_policy.arn
  role       = aws_iam_role.mb_aem_aws_backup_role.name
}

####################
# Assign S3 buckets for the backup
####################
resource "aws_backup_selection" "s3_backup_selection" {
    iam_role_arn = aws_iam_role.mb_aem_aws_backup_role.arn
    name         = "${local.common_name_prefix}-s3-selection"
    plan_id      = aws_backup_plan.mb_aem_s3_backup_plan.id

    resources = [aws_s3_bucket.nrg_dev_static_assets.arn]
}

####################
# SNS notifications for the backup jobs
####################
resource "aws_sns_topic" "aem_backup_job_updates" {
  name = "${local.common_name_prefix}-backup-updates-topic"
}

resource "aws_sns_topic_policy" "aem_backup_job_updates" {
  arn = aws_sns_topic.aem_backup_job_updates.arn
  policy = data.aws_iam_policy_document.aem_backup_job_updates_sns_policy_doc.json
}

data "aws_iam_policy_document" "aem_backup_job_updates_sns_policy_doc" {
  version = "2012-10-17"
  statement {
    sid    = "SNSAccessToBackup"
    effect = "Allow"
    actions = [
      "sns:Publish"
    ]
    resources = ["${aws_sns_topic.aem_backup_job_updates.arn}"]
    principals {
      type        = "Service"
      identifiers = ["backup.amazonaws.com"]
    }
  }
}

resource "aws_backup_vault_notifications" "aem_backup_job_updates" {
  backup_vault_name   = aws_backup_vault.mb_aem_backup_vault.name
  sns_topic_arn       = aws_sns_topic.aem_backup_job_updates.arn
  backup_vault_events = local.backup_vault_events
}

resource "aws_sns_topic_subscription" "aem_backup_job_updates" {
  for_each  = toset(local.aem_backup_notifications_emails)
  topic_arn = "${aws_sns_topic.aem_backup_job_updates.arn}"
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