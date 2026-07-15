####################
# Create VPC Endpoint for accessing S3 private buckets from VPC
####################
resource "aws_vpc_endpoint" "homeprotection_dev_s3" {
  vpc_id            = data.terraform_remote_state.infrastructure_homeprotection_dev.outputs.vpc_id
  service_name      = "com.amazonaws.${local.aws_region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [data.terraform_remote_state.infrastructure_homeprotection_dev.outputs.vpc_default_route_table_id]
  policy            = data.aws_iam_policy_document.nrgp_hpwl_vpc_gateway_endpoint_access.json

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-vpc-endpoint-s3"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-s3"
  })
}

####################
# Create VPC Endpoint for accessing SSM Parameter Store from VPC
####################
resource "aws_vpc_endpoint" "homeprotection_dev_ssm" {
  vpc_id              = data.terraform_remote_state.infrastructure_homeprotection_dev.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.ssm"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.homeprotection_dev_nrgp_hpwl_vpce_sg.id]
  subnet_ids          = values(data.terraform_remote_state.infrastructure_homeprotection_dev.outputs.nrgp_hpwl_vpcendpoints_subnets)
  policy              = data.aws_iam_policy_document.nrgp_hpwl_vpc_interface_endpoint_access.json

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-vpc-endpoint-ssm"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-ssm"
  })
}

####################
# Create VPC Endpoint for accessing Secrets Manager from VPC
####################
resource "aws_vpc_endpoint" "homeprotection_dev_secrets_mgr" {
  vpc_id              = data.terraform_remote_state.infrastructure_homeprotection_dev.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.secretsmanager"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.homeprotection_dev_nrgp_hpwl_vpce_sg.id]
  subnet_ids          = values(data.terraform_remote_state.infrastructure_homeprotection_dev.outputs.nrgp_hpwl_vpcendpoints_subnets)
  policy              = data.aws_iam_policy_document.nrgp_hpwl_vpc_interface_endpoint_access.json

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-vpc-endpoint-secrets-mgr"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-secrets-mgr"
  })
}

####################
# Create VPC Endpoint for accessing CloudWatch Logs from VPC
####################
resource "aws_vpc_endpoint" "homeprotection_dev_cloudwatch_logs" {
  vpc_id              = data.terraform_remote_state.infrastructure_homeprotection_dev.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.logs"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.homeprotection_dev_nrgp_hpwl_vpce_sg.id]
  subnet_ids          = values(data.terraform_remote_state.infrastructure_homeprotection_dev.outputs.nrgp_hpwl_vpcendpoints_subnets)
  policy              = data.aws_iam_policy_document.nrgp_hpwl_vpc_interface_endpoint_access.json

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-vpc-endpoint-cloudwatch-logs"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-cloudwatch-logs"
  })
}

####################
# Create API Gateway VPC Endpoint for private APIs
####################
resource "aws_vpc_endpoint" "homeprotection_dev_api_gateway" {
  vpc_id              = data.terraform_remote_state.infrastructure_homeprotection_dev.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.execute-api"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.homeprotection_dev_nrgp_hpwl_vpce_sg.id]
  subnet_ids          = values(data.terraform_remote_state.infrastructure_homeprotection_dev.outputs.nrgp_hpwl_vpcendpoints_subnets)
  policy              = data.aws_iam_policy_document.nrgp_hpwl_vpc_api_gateway_endpoint_access.json

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-vpc-endpoint-api-gateway"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-api-gateway"
  })
}
