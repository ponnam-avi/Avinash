####################
# Marketplace  Security Group 
####################
resource "aws_security_group" "data_marketplace_stage_api_endpoint_sg" {
  name   = "${local.brand}-${local.project}-data-marketplace-stage-api-endpoint-sg${local.environment}"
  vpc_id = aws_vpc.nrg_datalake_stage.id
  ingress {
    from_port = 0
    to_port   = 0
    protocol  = "-1"
    cidr_blocks = [
      local.vpc_options.vpc_cidr_block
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
      Name           = "${local.data_mktplace_common_name_prefix}-data-marketplace-stage-api-endpoint-sg"
      OWResourceName = "${local.data_mktplace_common_name_prefix}-data-marketplace-stage-api-endpoint-sg"
    }
  )
}
