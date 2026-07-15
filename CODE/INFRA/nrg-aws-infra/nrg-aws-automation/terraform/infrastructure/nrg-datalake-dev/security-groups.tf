####################
# Marketplace  Security Group 
####################
resource "aws_security_group" "data_marketplace_dev_api_endpoint_sg" {
  name   = "${local.brand}-${local.project}-data-marketplace-dev-api-endpoint-sg${local.environment}"
  vpc_id = aws_vpc.new_nrg_datalake_dev_vpc.id
  ingress {
    from_port = 0
    to_port   = 0
    protocol  = "-1"
    cidr_blocks = [
      local.new_vpc_options.vpc_cidr_block
    ]
  }
  egress {
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
  }
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.data_mktplace_common_name_prefix}-data-marketplace-dev-api-endpoint-sg"
      OWResourceName = "${local.data_mktplace_common_name_prefix}-data-marketplace-dev-api-endpoint-sg"
    }
  )
}