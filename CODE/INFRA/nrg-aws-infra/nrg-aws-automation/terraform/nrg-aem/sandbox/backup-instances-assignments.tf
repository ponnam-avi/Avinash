####################
# Create Lambda function to assign Author instances to backup plan. 
# This function will be executed every night to re-assign ec2 instances to the backup plan to handle any ec2 changes due to asg or manual events.
####################

data "archive_file" "pb_aem_author_backup_plan_assignments_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/la-pb-aem-author-backup-plan-assignments.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/la-ec2-backup-plan-assignments.py.tftpl",
    {
      tag_key      = "Name",
      tag_value       = jsonencode(local.aem_author_instances_for_backup),
      backup_plan_name = "${local.common_name_prefix}-author-backup-plan"
      account_id = local.aws_account_id.nrg_sandbox
      role_name = "${local.common_name_prefix}-backup-role"
      backup_plan_selection_name = "${local.common_name_prefix}-author-selection"
  })
  filename = "la-pb-aem-author-backup-plan-assignments.py"
  }
}

resource "aws_lambda_function" "pb_aem_author_backup_plan_assignments_fn" {
  filename         = data.archive_file.pb_aem_author_backup_plan_assignments_zip.output_path
  function_name    = "${local.common_name_prefix}-author-backup-plan-assignments-fn"
  role             = module.aem_ec2_iam_role_sandbox.role_arn
  handler          = "la-pb-aem-author-backup-plan-assignments.handler"
  runtime          = "python3.13"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.pb_aem_author_backup_plan_assignments_zip.output_base64sha256
  timeout          = 5

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-author-backup-plan-assignments-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-author-backup-plan-assignments-fn"
    }
  )
}

resource "aws_cloudwatch_event_target" "pb_aem_author_backup_plan_assignments" {
    rule = aws_cloudwatch_event_rule.pb_aem_author_backup_plan_assignments_fn_schedule.name
    target_id = "pb_aem_author_backup_plan_assignments_fn"
    arn = aws_lambda_function.pb_aem_author_backup_plan_assignments_fn.arn
}

resource "aws_lambda_permission" "pb_aem_author_backup_plan_assignments" {
    statement_id = "AllowExecutionFromCloudWatch"
    action = "lambda:InvokeFunction"
    function_name = aws_lambda_function.pb_aem_author_backup_plan_assignments_fn.function_name
    principal = "events.amazonaws.com"
    source_arn    = aws_cloudwatch_event_rule.pb_aem_author_backup_plan_assignments_fn_schedule.arn
}

resource "aws_cloudwatch_event_rule" "pb_aem_author_backup_plan_assignments_fn_schedule" {
    name = "pb-aem-author-ec2-backup-plan-assignment"
    description = "PB AEM Nightly assignments of Author EC2 instances to a backup plan"
    schedule_expression = local.aem_pb_author_backup_assignments_schedule
}

resource "aws_lambda_function_event_invoke_config" "pb_aem_author_backup_plan_assignments" {
  function_name = aws_lambda_function.pb_aem_author_backup_plan_assignments_fn.function_name
  qualifier     = "$LATEST"

  destination_config {
    on_failure {
      destination = aws_sns_topic.aem_backup_job_assignments.arn
    }

    on_success {
      destination = aws_sns_topic.aem_backup_job_assignments.arn
    }
  }
}

####################
# Create Lambda function to assign WWW instances to backup plan. 
# This function will be executed every night to re-assign ec2 instances to the backup plan to handle any ec2 changes due to asg or manual events.
####################

data "archive_file" "pb_aem_www_backup_plan_assignments_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/la-pb-aem-www-backup-plan-assignments.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/la-ec2-backup-plan-assignments.py.tftpl",
    {
      tag_key      = "Name",
      tag_value       = jsonencode(local.aem_www_instances_for_backup),
      backup_plan_name = "${local.common_name_prefix}-www-backup-plan"
      account_id = local.aws_account_id.nrg_sandbox
      role_name = "${local.common_name_prefix}-backup-role"
      backup_plan_selection_name = "${local.common_name_prefix}-www-selection"
  })
  filename = "la-pb-aem-www-backup-plan-assignments.py"
  }
}

resource "aws_lambda_function" "pb_aem_www_backup_plan_assignments_fn" {
  filename         = data.archive_file.pb_aem_www_backup_plan_assignments_zip.output_path
  function_name    = "${local.common_name_prefix}-www-backup-plan-assignments-fn"
  role             = module.aem_ec2_iam_role_sandbox.role_arn
  handler          = "la-pb-aem-www-backup-plan-assignments.handler"
  runtime          = "python3.13"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.pb_aem_www_backup_plan_assignments_zip.output_base64sha256
  timeout          = 5

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-www-backup-plan-assignments-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-www-backup-plan-assignments-fn"
    }
  )
}

resource "aws_cloudwatch_event_target" "pb_aem_www_backup_plan_assignments" {
    rule = aws_cloudwatch_event_rule.pb_aem_www_backup_plan_assignments_fn_schedule.name
    target_id = "pb_aem_www_backup_plan_assignments_fn"
    arn = aws_lambda_function.pb_aem_www_backup_plan_assignments_fn.arn
}

resource "aws_lambda_permission" "pb_aem_www_backup_plan_assignments" {
    statement_id = "AllowExecutionFromCloudWatch"
    action = "lambda:InvokeFunction"
    function_name = aws_lambda_function.pb_aem_www_backup_plan_assignments_fn.function_name
    principal = "events.amazonaws.com"
    source_arn    = aws_cloudwatch_event_rule.pb_aem_www_backup_plan_assignments_fn_schedule.arn
}

resource "aws_cloudwatch_event_rule" "pb_aem_www_backup_plan_assignments_fn_schedule" {
    name = "pb-aem-www-ec2-backup-plan-assignment"
    description = "PB AEM Nightly assignments of Author EC2 instances to a backup plan"
    schedule_expression = local.aem_pb_www_backup_assignments_schedule
}

resource "aws_lambda_function_event_invoke_config" "pb_aem_www_backup_plan_assignments" {
  function_name = aws_lambda_function.pb_aem_www_backup_plan_assignments_fn.function_name
  qualifier     = "$LATEST"

  destination_config {
    on_failure {
      destination = aws_sns_topic.aem_backup_job_assignments.arn
    }

    on_success {
      destination = aws_sns_topic.aem_backup_job_assignments.arn
    }
  }
}

####################
# SNS notifications for the ec2 assignment lambda output
####################
resource "aws_sns_topic" "aem_backup_job_assignments" {
  name = "${local.common_name_prefix}-backup-assignments-topic"
}

resource "aws_sns_topic_subscription" "aem_backup_job_assignments" {
  for_each  = toset(local.aem_backup_notifications_emails)
  topic_arn = "${aws_sns_topic.aem_backup_job_assignments.arn}"
  protocol  = "email"
  endpoint  = each.value
  filter_policy = jsonencode({
    "responsePayload": {
        "$or": [
        {
            "statusCode": [
                500
            ]
        },
        {
            "body": [
                {
                    "prefix": "Instance"
                }
            ]
        }
        ]
    }
 })
 filter_policy_scope = "MessageBody"
}

