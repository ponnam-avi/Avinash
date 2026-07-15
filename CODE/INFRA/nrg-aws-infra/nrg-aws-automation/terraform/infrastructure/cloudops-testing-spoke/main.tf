
####################
# Invoke Module to create CloudWatch log role for VPC flow logs
####################
module "cloudops_testing_spoke_cloudwatch_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "${local.company}-${local.brand}-cloudwatch-log-role-${local.environment}"
  role_description = "${local.account}  Account CloudWatch Log Role"

  trusted_arns = [
    "vpc-flow-logs.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    "${local.account}_${local.environment}_CloudWatch_Log_Access" = data.aws_iam_policy_document.cloudops_testing_spoke_cloudwatch_log_access.json
  }
}

####################
# Enable VPC Flow Logs
####################
resource "aws_flow_log" "cloudops_testing_spoke_flow_log" {
  iam_role_arn    = module.cloudops_testing_spoke_cloudwatch_role.role_arn
  log_destination = aws_cloudwatch_log_group.cloudops_testing_spoke_log_group.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.cloudops_testing_spoke_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.vpc_flowlog_name}"
  })
}

####################
# Create CloudWatch Log Group
####################
resource "aws_cloudwatch_log_group" "cloudops_testing_spoke_log_group" {
  name = "${local.brand}-${local.environment}-vpc-log-group"
}

resource "null_resource" "dummy" {}
