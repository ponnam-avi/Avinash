####################
# Invoke Module to create CloudWatch log role for VPC flow logs
####################
module "nrg_shared_network_cloudwatch_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "${local.company}-${replace(local.account, "_", "-")}-cloudwatch-log-role-${local.environment}"
  role_description = "NRG Shared Network Account CloudWatch Log Role"

  trusted_arns = [
    "vpc-flow-logs.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Shared_Network_CloudWatch_Log_Access = data.aws_iam_policy_document.nrg_shared_network_cloudwatch_log_access.json
  }
}

# Enable VPC Flow Logs
# Jawad: Replace name with standard name. Make a note of existing name so that it can be reverted if needed.
resource "aws_flow_log" "nrg_shared_network" {
  iam_role_arn    = module.nrg_shared_network_cloudwatch_role.role_arn
  log_destination = aws_cloudwatch_log_group.nrg_shared_network.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.nrg_shared_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc-flow-logs"
  })
}

# Create CloudWatch log group for VPC Flow logs
resource "aws_cloudwatch_log_group" "nrg_shared_network" {
  name = "${local.brand}-${replace(local.account, "_", "-")}-vpc-log-group"

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-cloudwatch-log-group"
  })
}
