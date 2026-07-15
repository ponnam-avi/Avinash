####################
# Create VPC Endpoint for accessing S3 private buckets from VPC
####################
resource "aws_vpc_endpoint" "nei_stage_s3" {
  vpc_id            = data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.vpc_id
  service_name      = "com.amazonaws.${local.aws_region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.vpc_default_route_table_id]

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
resource "aws_vpc_endpoint" "nei_stage_ssm" {
  vpc_id              = data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.ssm"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.simplysmart_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.app_subnets)

  # The eni's for the Auto Scaling Group must be created first since those are used by NGIX Proxy EC2 instances and statically assigned and referenced by on-premise load balancer
  depends_on = [
    aws_network_interface.nei_web1,
    aws_network_interface.nei_web2,
    aws_network_interface.nei_web3,
    aws_network_interface.nei_web4
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-ssm"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-ssm"
    }
  )
}

####################
# Create VPC Endpoint for accessing Private API Gateway from VPC
####################
resource "aws_vpc_endpoint" "nei_stage_private_api_gw" {
  vpc_id              = data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.execute-api"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.simplysmart_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.app_subnets)

  # The eni's for the Auto Scaling Group must be created first since those are used by NGIX Proxy EC2 instances and statically assigned and referenced by on-premise load balancer
  depends_on = [
    aws_network_interface.nei_web1,
    aws_network_interface.nei_web2,
    aws_network_interface.nei_web3,
    aws_network_interface.nei_web4
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-api-gw"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-api-gw"
    }
  )
}

####################
# Create VPC Endpoint for accessing Secrets Manager from VPC
####################
resource "aws_vpc_endpoint" "nei_stage_secrets_mgr" {
  vpc_id              = data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.secretsmanager"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.simplysmart_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.app_subnets)

  # The eni's for the Auto Scaling Group must be created first since those are used by NGIX Proxy EC2 instances and statically assigned and referenced by on-premise load balancer
  depends_on = [
    aws_network_interface.nei_web1,
    aws_network_interface.nei_web2,
    aws_network_interface.nei_web3,
    aws_network_interface.nei_web4
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-secrets-mgr"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-secrets-mgr"
    }
  )
}

####################
# Create VPC Endpoint for accessing SNS from VPC
####################
resource "aws_vpc_endpoint" "nei_stage_sns" {
  vpc_id              = data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.sns"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.simplysmart_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.app_subnets)

  # The eni's for the Auto Scaling Group must be created first since those are used by NGIX Proxy EC2 instances and statically assigned and referenced by on-premise load balancer
  depends_on = [
    aws_network_interface.nei_web1,
    aws_network_interface.nei_web2,
    aws_network_interface.nei_web3,
    aws_network_interface.nei_web4
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-sns"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-sns"
    }
  )
}
