####################
# Create Lambda function on de-canada dev to set log retention on lambda loggroups 
# This will be triggered on schedule.
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

resource "aws_cloudwatch_event_rule" "de_canada_dev_loggroup_retention_schedule" {
  name                = "${local.common_name_prefix}-loggroup-retention-schedule"
  description         = "Schedule for CloudWatch Loggroup retention Lambda Function"
  schedule_expression = "cron(0 0 * * ? *)"
}

resource "aws_cloudwatch_event_target" "de_canada_dev_loggroup_retention_schedule_lambda" {
  rule      = aws_cloudwatch_event_rule.de_canada_dev_loggroup_retention_schedule.name
  target_id = "de_canada_dev_la_cloudwatch_loggroup_retention_function"
  arn       = aws_lambda_function.de_canada_dev_la_cloudwatch_loggroup_retention_function.arn
}

resource "aws_lambda_permission" "allow_events_bridge_to_run_lambda" {
  statement_id  = "AllowExecutionFromCloudWatch"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.de_canada_dev_la_cloudwatch_loggroup_retention_function.function_name
  principal     = "events.amazonaws.com"
}

data "archive_file" "de_canada_dev_la_cloudwatch_loggroup_retention_zip" {
  type             = "zip"
  output_path      = "../../nrg-digital-commons/lambdas/archive/de-canada-dev-la-cloudwatch-loggroup-retention.zip"
  output_file_mode = "0666"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/la-set-cloudwatch-loggroup-retention.py.tfpl",
    {
      logs_group_name_pattern = "/aws/lambda/"
      REGIONS_TO_SCAN         = "us-east-1"
  })
  filename = "de-canada-dev-la-set-cloudwatch-loggroup-retention.py"
  }
}

resource "aws_lambda_function" "de_canada_dev_la_cloudwatch_loggroup_retention_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/de-canada-dev-la-cloudwatch-loggroup-retention.zip"
  function_name    = "${local.common_name_prefix}-la-cloudwatch-loggroup-retention"
  role             = module.de_canada_dev_lambda_execution_role.role_arn
  handler          = "de-canada-dev-la-set-cloudwatch-loggroup-retention.lambda_handler"
  runtime          = "python3.13"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.de_canada_dev_la_cloudwatch_loggroup_retention_zip.output_base64sha256
  timeout          = 500
  memory_size      = 500
  environment {
    variables = {
      REGIONS_TO_SCAN = "us-east-1"
      RETENTION_DAYS = 30
      LOG_GROUP_NAME_PATTERNS = "/aws/lambda/"
      LOG_GROUP_NAMES_TO_AVOID = "/aws/lambda/aws-controltower-NotificationForwarder"
    }
  }
  depends_on = [
    data.archive_file.de_canada_dev_la_cloudwatch_loggroup_retention_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-canada-dev-la-cloudwatch-loggroup-retention-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-canada-dev-la-cloudwatch-loggroup-retention-function"
    }
  )
}