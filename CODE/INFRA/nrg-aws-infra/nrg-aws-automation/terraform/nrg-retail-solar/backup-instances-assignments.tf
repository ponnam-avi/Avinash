####################
# Create Lambda function to assign Retail Solar instances to backup plan. 
# This function will be executed every night to re-assign ec2 instances to the backup plan to handle any ec2 changes due to asg or manual events.
####################
resource "local_file" "retail_solar_sql_backup_plan_assignments" {
  content = templatefile("../nrg-digital-commons/lambdas/source/la-ec2-backup-plan-assignments.py.tftpl",
    {
      tag_key      = "Name",
      tag_value       = jsonencode(local.retail_solar_sql_instances_for_backup),
      backup_plan_name = "${local.common_name_prefix}-sql-backup-plan"
      account_id = local.aws_account_id.nrg_retail_solar_dev
      role_name = "${local.common_name_prefix}-backup-role"
      backup_plan_selection_name = "${local.common_name_prefix}-sql-backup-selection"
  })
  filename = "../nrg-digital-commons/lambdas/source/la-retail-solar-sql-backup-plan-assignments.py"
}

data "archive_file" "retail_solar_sql_backup_plan_assignments_zip" {
  type        = "zip"
  output_path = "../nrg-digital-commons/lambdas/archive/la-retail-solar-sql-backup-plan-assignments.zip"
  source_file = local_file.retail_solar_sql_backup_plan_assignments.filename
}

resource "aws_lambda_function" "retail_solar_sql_backup_plan_assignments_fn" {
  filename         = data.archive_file.retail_solar_sql_backup_plan_assignments_zip.output_path
  function_name    = "${local.common_name_prefix}-retail-solar-sql-backup-plan-assignments-fn"
  role             = module.solar_ec2_iam_role_dev.role_arn
  handler          = "la-retail-solar-sql-backup-plan-assignments.handler"
  runtime          = "python3.8"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.retail_solar_sql_backup_plan_assignments_zip.output_base64sha256
  timeout          = 5

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-sql-backup-plan-assignments-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-sql-backup-plan-assignments-fn"
    }
  )
}

resource "aws_cloudwatch_event_target" "retail_solar_sql_backup_plan_assignments" {
    rule = aws_cloudwatch_event_rule.retail_solar_sql_backup_plan_assignments_fn_schedule.name
    target_id = "retail_solar_sql_backup_plan_assignments_fn"
    arn = aws_lambda_function.retail_solar_sql_backup_plan_assignments_fn.arn
}

resource "aws_lambda_permission" "retail_solar_sql_backup_plan_assignments" {
    statement_id = "AllowExecutionFromCloudWatch"
    action = "lambda:InvokeFunction"
    function_name = aws_lambda_function.retail_solar_sql_backup_plan_assignments_fn.function_name
    principal = "events.amazonaws.com"
    source_arn    = aws_cloudwatch_event_rule.retail_solar_sql_backup_plan_assignments_fn_schedule.arn
}

resource "aws_cloudwatch_event_rule" "retail_solar_sql_backup_plan_assignments_fn_schedule" {
    name = "retail-solar-sql-ec2-backup-plan-assignment"
    description = "Retail Solar SQL Nightly assignments of EC2 instances to a backup plan"
    schedule_expression = local.solar_sql_server_backup_schedule
}

resource "aws_lambda_function_event_invoke_config" "retail_solar_sql_backup_plan_assignments" {
  function_name = aws_lambda_function.retail_solar_sql_backup_plan_assignments_fn.function_name
  qualifier     = "$LATEST"

  destination_config {
    on_failure {
      destination = aws_sns_topic.retail_solar_backup_job_assignments.arn
    }

    on_success {
      destination = aws_sns_topic.retail_solar_backup_job_assignments.arn
    }
  }
}

####################
# Create Lambda function to assign GreenCo report instances to backup plan. 
# This function will be executed every night to re-assign ec2 instances to the backup plan to handle any ec2 changes due to asg or manual events.
####################
resource "local_file" "greenco_report_backup_plan_assignments" {
  content = templatefile("../nrg-digital-commons/lambdas/source/la-ec2-backup-plan-assignments.py.tftpl",
    {
      tag_key      = "Name",
      tag_value       = jsonencode(local.greenco_report_instances_for_backup),
      backup_plan_name = "${local.common_name_prefix}-greenco-report-backup-plan"
      account_id = local.aws_account_id.nrg_retail_solar_dev
      role_name = "${local.common_name_prefix}-backup-role"
      backup_plan_selection_name = "${local.common_name_prefix}-greenco-report-selection"
  })
  filename = "../nrg-digital-commons/lambdas/source/la-greenco-report-backup-plan-assignments.py"
}

data "archive_file" "greenco_report_backup_plan_assignments_zip" {
  type        = "zip"
  output_path = "../nrg-digital-commons/lambdas/archive/la-greenco-report-backup-plan-assignments.zip"
  source_file = local_file.greenco_report_backup_plan_assignments.filename
}

resource "aws_lambda_function" "greenco_report_backup_plan_assignments_fn" {
  filename         = data.archive_file.greenco_report_backup_plan_assignments_zip.output_path
  function_name    = "${local.common_name_prefix}-greenco-report-backup-plan-assignments-fn"
  role             = module.solar_ec2_iam_role_dev.role_arn
  handler          = "la-greenco-report-backup-plan-assignments.handler"
  runtime          = "python3.8"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.greenco_report_backup_plan_assignments_zip.output_base64sha256
  timeout          = 5

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-greenco-report-backup-plan-assignments-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-greenco-report-backup-plan-assignments-fn"
    }
  )
}

resource "aws_cloudwatch_event_target" "greenco_report_backup_plan_assignments" {
    rule = aws_cloudwatch_event_rule.greenco_report_backup_plan_assignments_fn_schedule.name
    target_id = "greenco_report_backup_plan_assignments_fn"
    arn = aws_lambda_function.greenco_report_backup_plan_assignments_fn.arn
}

resource "aws_lambda_permission" "greenco_report_backup_plan_assignments" {
    statement_id = "AllowExecutionFromCloudWatch"
    action = "lambda:InvokeFunction"
    function_name = aws_lambda_function.greenco_report_backup_plan_assignments_fn.function_name
    principal = "events.amazonaws.com"
    source_arn    = aws_cloudwatch_event_rule.greenco_report_backup_plan_assignments_fn_schedule.arn
}

resource "aws_cloudwatch_event_rule" "greenco_report_backup_plan_assignments_fn_schedule" {
    name = "greenco-report-ec2-backup-plan-assignment"
    description = "Retail Solar Greenco Report Nightly assignments of EC2 instances to a backup plan"
    schedule_expression = local.greenco_report_backup_schedule
}

resource "aws_lambda_function_event_invoke_config" "greenco_report_backup_plan_assignments" {
  function_name = aws_lambda_function.greenco_report_backup_plan_assignments_fn.function_name
  qualifier     = "$LATEST"

  destination_config {
    on_failure {
      destination = aws_sns_topic.retail_solar_backup_job_assignments.arn
    }

    on_success {
      destination = aws_sns_topic.retail_solar_backup_job_assignments.arn
    }
  }
}

####################
# SNS notifications for the ec2 assignment lambda output
####################
resource "aws_sns_topic" "retail_solar_backup_job_assignments" {
  name = "${local.common_name_prefix}-backup-assignments-topic"
}

resource "aws_sns_topic_subscription" "retail_solar_backup_job_assignments" {
  for_each  = toset(local.retail_solar_backup_notifications_emails)
  topic_arn = "${aws_sns_topic.retail_solar_backup_job_assignments.arn}"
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