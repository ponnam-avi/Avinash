####################
# Create VPC Endpoint for accessing SSM Parameter Store from VPC
####################
resource "aws_vpc_endpoint" "cni_stage_ssm" {
  vpc_id              = data.terraform_remote_state.cni_stage_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.ssm"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.businessapi_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.cni_stage_infrastructure_workspace.outputs.businessapi_app_subnets)

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc-endpoint-ssm"
  })
}

####################
# Create VPC Endpoint for accessing API Gateway from VPC
####################
resource "aws_vpc_endpoint" "cni_stage_businessapi_api_gw" {
  vpc_id              = data.terraform_remote_state.cni_stage_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.execute-api"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.businessapi_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.cni_stage_infrastructure_workspace.outputs.businessapi_app_subnets)

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc-endpoint-api-gw"
  })
}

####################
# Create VPC Endpoint for accessing Secrets Manager from VPC
####################
resource "aws_vpc_endpoint" "cni_stage_secrets_mgr" {
  vpc_id              = data.terraform_remote_state.cni_stage_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.secretsmanager"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.businessapi_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.cni_stage_infrastructure_workspace.outputs.businessapi_app_subnets)

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc-endpoint-secrets-mgr"
  })
}
