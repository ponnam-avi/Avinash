
resource "aws_backup_vault" "this" {
  name = "${var.backup_policy.resource_tag_filter}-vault"

  tags = merge(var.common_tags, { 
    Name = "${var.backup_policy.resource_tag_filter}-backup-vault"
  })
}

resource "aws_backup_plan" "this" {
  name = "${var.backup_policy.resource_tag_filter}-plan"

  rule {
    rule_name         = "daily-snapshot"
    target_vault_name = aws_backup_vault.this.name
    schedule          = var.backup_policy.schedule 

    lifecycle {
      delete_after = var.backup_policy.retention_days
      # Optional: Add cold storage transition if needed
      # cold_storage_after = var.backup_policy.retention_days + 90
    }
    # Optional: Add copy actions if needed
    # copy_action { ... }
  }

  tags = merge(var.common_tags, { 
    Name = "${var.backup_policy.resource_tag_filter}-backup-plan"
  })
}

resource "aws_backup_selection" "this" {
  name         = "${var.backup_policy.resource_tag_filter}-selection"
  iam_role_arn = data.aws_iam_role.backup.arn
  plan_id      = aws_backup_plan.this.id

  
  selection_tag {
    type  = "STRINGEQUALS"
    key   = var.backup_policy.resource_tag_key 
    value = var.backup_policy.resource_tag_filter
  }

}

data "aws_iam_role" "backup" {
  # Looks up the default AWS Backup role. Ensure it exists and has permissions.
  name = "AWSBackupDefaultServiceRole"
}