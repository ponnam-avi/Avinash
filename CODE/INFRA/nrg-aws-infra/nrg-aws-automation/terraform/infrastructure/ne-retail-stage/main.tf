
####################
# Invoke Module to create CloudWatch log role for VPC flow logs
####################
module "ne_retail_cloudwatch_role_dev" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "${local.company}-${local.brand}-cloudwatch-log-role-${local.environment}"
  role_description = "NE Retail Dev Account CloudWatch Log Role"

  trusted_arns = [
    "vpc-flow-logs.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_ne_retail_stage_CloudWatch_Log_Access = data.aws_iam_policy_document.ne_retail_cloudwatch_log_access.json
  }
}

####################
# Enable VPC Flow Logs
####################
resource "aws_flow_log" "ne_retail_stage" {
  iam_role_arn    = module.ne_retail_cloudwatch_role_dev.role_arn
  log_destination = aws_cloudwatch_log_group.ne_retail_stage.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.ne_retail_stage_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-flow-logs"
  })
}

####################
# Create CloudWatch Log Group
####################
resource "aws_cloudwatch_log_group" "ne_retail_stage" {
  name = "${local.brand}-${local.environment}-vpc-log-group"
}

resource "null_resource" "dummy" {}
