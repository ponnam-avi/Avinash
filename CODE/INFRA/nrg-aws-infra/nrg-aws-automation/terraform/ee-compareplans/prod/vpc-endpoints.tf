####################
# Create VPC Endpoint for accessing S3 private buckets from VPC
####################
resource "aws_vpc_endpoint" "ee_prod_s3" {
  vpc_id            = data.terraform_remote_state.ee_prod_infrastructure_workspace.outputs.vpc_id
  service_name      = "com.amazonaws.${local.aws_region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [data.terraform_remote_state.ee_prod_infrastructure_workspace.outputs.vpc_default_route_table_id]

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-vpc-endpoint-s3"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-s3"
  })
}

####################
# Create VPC Endpoint for accessing DynamoDB from VPC
####################
resource "aws_vpc_endpoint" "ee_prod_dynamodb" {
  vpc_id            = data.terraform_remote_state.ee_prod_infrastructure_workspace.outputs.vpc_id
  service_name      = "com.amazonaws.${local.aws_region}.dynamodb"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [data.terraform_remote_state.ee_prod_infrastructure_workspace.outputs.vpc_default_route_table_id]

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-vpc-endpoint-dynamodb"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-dynamodb"
  })
}

####################
# Create VPC Endpoint for accessing Private API Gateway from VPC
####################
resource "aws_vpc_endpoint" "ee_prod_compareplans_api_gw" {
  vpc_id              = data.terraform_remote_state.ee_prod_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.execute-api"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.compareplans_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.ee_prod_infrastructure_workspace.outputs.compareplans_app_subnets)

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-vpc-endpoint-api-gw"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-api-gw"
  })
}

####################
# Create VPC Endpoint for accessing SSM Parameter Store from VPC
####################
resource "aws_vpc_endpoint" "ee_prod_ssm" {
  vpc_id              = data.terraform_remote_state.ee_prod_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.ssm"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.compareplans_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.ee_prod_infrastructure_workspace.outputs.compareplans_app_subnets)

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-vpc-endpoint-ssm"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-ssm"
  })
}


####################
# Create VPC Endpoint for accessing Secrets Manager from VPC
####################
resource "aws_vpc_endpoint" "ee_prod_secrets_mgr" {
  vpc_id              = data.terraform_remote_state.ee_prod_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.secretsmanager"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.compareplans_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.ee_prod_infrastructure_workspace.outputs.compareplans_app_subnets)

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-vpc-endpoint-secrets-mgr"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-secrets-mgr"
  })
}
