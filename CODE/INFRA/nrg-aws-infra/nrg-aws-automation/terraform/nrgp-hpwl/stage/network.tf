####################
# Create Security Group For VPC Endpoints
####################
resource "aws_security_group" "homeprotection_stage_nrgp_hpwl_vpce_sg" {
  name   = "${local.brand}-${local.project}-vpce-${local.environment}"
  vpc_id = data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.vpc_id

  ingress {
    from_port = 443
    to_port   = 443
    protocol  = "tcp"

    cidr_blocks = [
      local.nrg_network_cidr
    ]
  }

  egress {
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-vpce-sg"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpce-sg"
  })
}

####################
# Create Lambda Security Group
####################
resource "aws_security_group" "homeprotection_stage_nrgp_hpwl_lambda_sg" {
  name   = "${local.brand}-${local.project}-lambda-${local.environment}"
  vpc_id = data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.vpc_id

  ingress {
    from_port = 443
    to_port   = 443
    protocol  = "tcp"

    cidr_blocks = [
      local.nrg_network_cidr
    ]
  }

  egress {
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-lambda-sg"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-lambda-sg"
  })
}

####################
# Security group for the temporary basic customer data store
####################
resource "aws_security_group" "homeprotection_stage_nrgp_hpwl_redis_sg" {
  name        = "${local.brand}-${local.project}-redis-${local.environment}"
  description = "Allow inbound Redis traffic to the customer data store instance from VPC"
  vpc_id      = data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.vpc_id

  ingress {
    description     = "Allow Redis traffic from project Lambda functions"
    from_port       = local.customer_cache_instance.port
    to_port         = local.customer_cache_instance.port
    protocol        = "tcp"
    security_groups = [aws_security_group.homeprotection_stage_nrgp_hpwl_lambda_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-redis-sg"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-redis-sg"
  })
}
