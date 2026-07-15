
####################
# Invoke Module to create CloudWatch log role for VPC flow logs
####################
module "nrg_api_prelive_cloudwatch_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "${local.company}-${local.brand}-cloudwatch-log-role-${local.environment}"
  role_description = "NRG API prelive Account CloudWatch Log Role"

  trusted_arns = [
    "vpc-flow-logs.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_nrg_api_prelive_CloudWatch_Log_Access = data.aws_iam_policy_document.nrg_api_prelive_cloudwatch_log_access.json
  }
}

####################
# Enable VPC Flow Logs
####################
resource "aws_flow_log" "nrg_api_prelive" {
  iam_role_arn    = module.nrg_api_prelive_cloudwatch_role.role_arn
  log_destination = aws_cloudwatch_log_group.nrg_api_prelive.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.nrg_api_prelive_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-flow-logs"
  })
}

####################
# Create CloudWatch Log Group
####################
resource "aws_cloudwatch_log_group" "nrg_api_prelive" {
  name = "${local.brand}-${local.environment}-vpc-log-group"
}

resource "null_resource" "dummy" {}

