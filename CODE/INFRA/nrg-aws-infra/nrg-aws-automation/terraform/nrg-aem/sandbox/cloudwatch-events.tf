####################
# Create CloudWatch Event Rule for AutoScaleGroup Life Cycle Events
####################
resource "aws_cloudwatch_event_rule" "nrg_aem_sandbox_autoscale_event" {
  name          = "${local.common_name_prefix}-autoscale-events"
  description   = "Rules to capture AutoScale Life Cycle Events"
  state    = "ENABLED"
  event_pattern = <<EOF
{
  "source": [
    "aws.autoscaling"
  ],
  "detail-type": [
    "EC2 Instance-terminate Lifecycle Action"
  ],
  "detail": {
    "AutoScalingGroupName": [
      "${aws_autoscaling_group.nrg_aem_utility_server_asg.name}"
    ]
  }
}
EOF
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-asg-event-rule"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-asg-event-rule"
    }
  )
}

resource "aws_cloudwatch_event_target" "nrg_aem_sandbox_autoscale_event_target" {
  rule = aws_cloudwatch_event_rule.nrg_aem_sandbox_autoscale_event.name
  arn  = aws_lambda_function.nrg_aem_sandbox_asg_trigger.arn
}

data "archive_file" "lambda_zip" {
  type        = "zip"
  output_path = "${path.module}/lambdas/archive/lambda_function.zip"
  source {
    content = templatefile("${path.module}/lambdas/source/log-auto-scale-event-v2.js.tftpl",
    {
      DNSName = "${local.zone_prefix}.${local.root_domain}"
  })
  filename = "log-auto-scale-event-v2.js"
  }
}

resource "aws_lambda_function" "nrg_aem_sandbox_asg_trigger" {
  filename         = "${path.module}/lambdas/archive/lambda_function.zip"
  function_name    = "${local.common_name_prefix}-log-autoscale-events-v2"
  role             = module.aem_lambda_execution_role_sandbox.role_arn
  handler          = "log-auto-scale-event-v2.handler"
  runtime          = "nodejs20.x"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.lambda_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-asg-event-function-v2"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-asg-event-function-v2"
    }
  )
}

resource "aws_lambda_permission" "nrg_aem_sandbox_asg_trigger" {
  statement_id  = "AllowExecutionFromCloudWatch"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.nrg_aem_sandbox_asg_trigger.function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.nrg_aem_sandbox_autoscale_event.arn
}
