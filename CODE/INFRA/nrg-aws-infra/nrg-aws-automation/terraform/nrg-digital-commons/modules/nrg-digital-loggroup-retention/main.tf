resource "aws_cloudwatch_event_rule" "loggroup_retention_schedule" {
  name                = "${var.common_name_prefix}-loggroup-retention-schedule"
  description         = "Schedule for CloudWatch Loggroup retention Lambda Function"
  schedule_expression = "${var.cron_expression}"
}

resource "aws_cloudwatch_event_target" "loggroup_retention_schedule_lambda" {
  rule      = aws_cloudwatch_event_rule.loggroup_retention_schedule.name
  target_id = "${var.target_id_prefix}_cloudwatch_loggroup_retention_function"
  arn       = aws_lambda_function.loggroup_retention_function.arn
}

resource "aws_lambda_permission" "allow_events_bridge_to_run_lambda" {
  statement_id  = "AllowExecutionFromCloudWatch"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.loggroup_retention_function.function_name
  principal     = "events.amazonaws.com"
}

resource "local_file" "loggroup_retention_local_file" {
  content = templatefile("../../nrg-digital-commons/lambdas/source/${var.template_filename}.py.tfpl",var.template_file_map)  
  filename = "../../nrg-digital-commons/lambdas/source/${var.function_handler_name}.py"
}

data "archive_file" "loggroup_retention_zip" {
  type        = "zip"
  output_path = "${var.function_handler_name}.zip"
  source_file = local_file.loggroup_retention_local_file.filename

  depends_on = [
    local_file.loggroup_retention_local_file
  ]
}

resource "aws_lambda_function" "loggroup_retention_function" {
  filename         = data.archive_file.loggroup_retention_zip.output_path
  function_name    = "${var.function_name}"
  role             = "${var.execution_role_arn}"
  handler          = "${var.function_handler_name}.lambda_handler"
  runtime          = "${var.function_runtime}"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.loggroup_retention_zip.output_base64sha256
  timeout          = 30
  memory_size      = 500
  environment {
    variables = {
      REGIONS_TO_SCAN = "${var.regions_to_scan}"
      RETENTION_DAYS = "${var.retention_days}"
      LOG_GROUP_NAME_PATTERNS = "${var.log_group_name_patterns}"
      LOG_GROUP_NAMES_TO_AVOID = "${var.log_group_names_to_avoid}"
    }
  }

  depends_on = [
    data.archive_file.loggroup_retention_zip
  ]

  tags = merge(
    "${var.common_tags}","${var.function_tags}"
  )
}