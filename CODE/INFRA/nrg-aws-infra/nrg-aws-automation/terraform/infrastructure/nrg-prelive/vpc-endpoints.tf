####################
# Create VPC Endpoint for accessing S3 private buckets from VPC
####################
resource "aws_vpc_endpoint" "nrg_prelive_s3" {
  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  service_name      = "com.amazonaws.${local.aws_region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [aws_vpc.nrg_prelive_vpc.default_route_table_id]

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-vpc-endpoint-s3"
    OWResourceName = "${local.common_name_prefix}-vpc-endpoint-s3"
  })
}

####################
# Create VPC Endpoint for accessing Private API Gateway from VPC
####################
resource "aws_vpc_endpoint" "nrg_prelive_private_api_gw" {
  vpc_id              = aws_vpc.nrg_prelive_vpc.id
  service_name        = "com.amazonaws.${local.aws_region}.execute-api"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.app_sg.id]
  subnet_ids          = values(aws_subnet.api_vpc_interface)[*].id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc-endpoint-private-api-gw"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-private-api-gw"
  })
}

resource "aws_vpc_endpoint" "nrg_vpc_gateway_endpoints" {
  for_each = local.gateway_vpc_endpoints
  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  service_name      = "com.amazonaws.${local.aws_region}.${each.key}"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [aws_vpc.nrg_prelive_vpc.default_route_table_id]

  tags = merge(local.common_tags,{
      Name           = "${local.common_name_prefix}-vpc-endpoint-${each.key}"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-${each.key}"
  }) 
}

resource "aws_vpc_endpoint" "nrg_vpc_interface_endpoints" {
  for_each   = local.interface_vpc_endpoints
  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  service_name      = "com.amazonaws.${local.aws_region}.${each.key}"
  vpc_endpoint_type = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.app_sg.id]
  subnet_ids          = values(aws_subnet.api_vpc_interface)[*].id

  tags = merge(local.common_tags,{
      Name           = "${local.common_name_prefix}-vpc-endpoint-${each.key}"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-${each.key}"
  }) 
}
