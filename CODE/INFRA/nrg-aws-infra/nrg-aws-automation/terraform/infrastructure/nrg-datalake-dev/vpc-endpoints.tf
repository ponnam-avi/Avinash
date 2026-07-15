####################
# Create VPC Endpoint for accessing API Gateway from VPC
####################
resource "aws_vpc_endpoint" "nrg_data_marketplace_dev_api_gw" {
  vpc_id              = aws_vpc.new_nrg_datalake_dev_vpc.id
  service_name        = "com.amazonaws.${local.aws_region}.execute-api"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.data_marketplace_dev_api_endpoint_sg.id]
  subnet_ids          = [for subnet in aws_subnet.data_marketplace_dev_vpcendpoints : subnet.id]
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.data_mktplace_common_name_prefix}-vpc-endpoint-api-gw"
      OWResourceName = "${local.data_mktplace_common_name_prefix}-vpc-endpoint-api-gw"
    }
  )
}