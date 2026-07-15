####################
# Create VPC Endpoint for accessing SSM Parameter Store from VPC
####################
resource "aws_vpc_endpoint" "nrg_dev_ssm" {
  vpc_id              = aws_vpc.nrg_business_oam_dev_vpc.id
  service_name        = "com.amazonaws.${local.aws_region}.ssm"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.broker_api_sg.id]
  subnet_ids          = [for subnet in aws_subnet.lambda : subnet.id]
  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc-endpoint-ssm"
  })
}
####################
# Create VPC Endpoint for accessing API Gateway from VPC
####################
resource "aws_vpc_endpoint" "nrg_dev_brokerapi_api_gw" {
  vpc_id              = aws_vpc.nrg_business_oam_dev_vpc.id
  service_name        = "com.amazonaws.${local.aws_region}.execute-api"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.broker_api_sg.id]
  subnet_ids          = [for subnet in aws_subnet.lambda : subnet.id]
  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc-endpoint-api-gw"
  })
}
####################
# Create VPC Endpoint for accessing Secrets Manager from VPC
####################
resource "aws_vpc_endpoint" "nrg_dev_secrets_mgr" {
  vpc_id              = aws_vpc.nrg_business_oam_dev_vpc.id
  service_name        = "com.amazonaws.${local.aws_region}.secretsmanager"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.broker_api_sg.id]
  subnet_ids          = [for subnet in aws_subnet.lambda : subnet.id]
  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc-endpoint-secrets-mgr"
  })
}