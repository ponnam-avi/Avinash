####################
# Create VPC Endpoint for accessing S3 private buckets from VPC
####################
resource "aws_vpc_endpoint" "nrg_ccr_stage_s3" {
  vpc_id            = data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.vpc_id
  service_name      = "com.amazonaws.${local.aws_region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.vpc_default_route_table_id]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-s3"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-s3"
    }
  )
}

####################
# Create VPC Endpoint for accessing SSM Parameter Store from VPC
####################
resource "aws_vpc_endpoint" "nrg_ccr_stage_ssm" {
  vpc_id              = data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.ssm"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.vpcendpoints_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-ssm"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-ssm"
    }
  )
}

###################
# Create VPC Endpoint for accessing CloudWatch from VPC
###################
resource "aws_vpc_endpoint" "nrg_ccr_stage_cloudwatch" {
  vpc_id              = data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.logs"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.vpcendpoints_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-cloudwatch-logs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-cloudwatch-logs"
    }
  )
}

###################
# Create VPC Endpoint for Publishing Message to Amazon SNS Topics from an Amazon VPC
###################
resource "aws_vpc_endpoint" "nrg_ccr_stage_sns" {
  vpc_id              = data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.sns"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.vpcendpoints_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-sns"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-sns"
    }
  )
}

###################
# Create VPC Endpoint for accessing Secrets Manager from VPC
###################
resource "aws_vpc_endpoint" "nrg_ccr_stage_secrets_mgr" {
  vpc_id              = data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.secretsmanager"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.vpcendpoints_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-secrets-mgr"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-secrets-mgr"
    }
  )
}

###################
# Create VPC Endpoint for accessing X-Ray from VPC
###################
resource "aws_vpc_endpoint" "nrg_ccr_stage_xray" {
  vpc_id              = data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.xray"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.vpcendpoints_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-xray"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-xray"
    }
  )
}
