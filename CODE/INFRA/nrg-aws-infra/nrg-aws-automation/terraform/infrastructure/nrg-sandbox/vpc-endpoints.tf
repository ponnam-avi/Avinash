####################
# Create VPC Endpoint for accessing S3 private buckets from VPC
####################
resource "aws_vpc_endpoint" "nrg_sandbox_s3" {
  vpc_id            = aws_vpc.nrg_dev_vpc.id
  service_name      = "com.amazonaws.${local.aws_region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [aws_vpc.nrg_dev_vpc.default_route_table_id]

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-vpc-endpoint-s3"
    OWResourceName = "${local.common_name_prefix}-vpc-endpoint-s3"
  })
}
