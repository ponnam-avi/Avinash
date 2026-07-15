####################
# Create VPC Endpoint for accessing Private API Gateway from VPC
####################
resource "aws_vpc_endpoint" "nrg_stage_private_api_gw" {
  vpc_id              = data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.execute-api"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = false
  security_group_ids  = [aws_security_group.wse_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.wse_app_subnets)

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc-endpoint-private-api-gw"
  })
}