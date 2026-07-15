####################
# Create s3 Bucket for SAM (Lambda's and CloudFormation Templates)
# This s3 bucket is for the entire brand to store cloud resources for Serverless development
####################
resource "aws_s3_bucket" "sam_bucket" {
  bucket = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-datalake-sam-artifacts"
  acl    = "private"

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-s3"
  })
}

####################
# Invoke Module to create CloudWatch log role for VPC flow logs
####################
module "nrg_datalake_cloudwatch_role_sandbox" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "${local.company}-${local.brand}-cloudwatch-log-role-${local.environment}"
  role_description = "NRG Datalake Sandbox Account CloudWatch Log Role"

  trusted_arns = [
    "vpc-flow-logs.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Datalake_Sandbox_CloudWatch_Log_Access = data.aws_iam_policy_document.nrg_datalake_cloudwatch_log_access.json
  }
}

####################
# Enable VPC Flow Logs
####################
resource "aws_flow_log" "nrg_datalake_sandbox" {
  iam_role_arn    = module.nrg_datalake_cloudwatch_role_sandbox.role_arn
  log_destination = aws_cloudwatch_log_group.nrg_datalake_sandbox.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.nrg_datalake_sandbox_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-flow-logs"
  })
}

####################
# Create CloudWatch Log Group
####################
resource "aws_cloudwatch_log_group" "nrg_datalake_sandbox" {
  name = "${local.brand}-${local.environment}-vpc-log-group"
}
