###################
# Create VPC Endpoint for accessing S3 private buckets from VPC
###################

resource "aws_vpc_endpoint" "digital_marketing_s3" {
  vpc_id            = data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_id
  service_name      = "com.amazonaws.${local.aws_region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_default_route_table_id]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-s3"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-s3"
    }
  )
}

###################
# Create VPC Endpoint for accessing SSM Parameter Store from VPC
###################

resource "aws_vpc_endpoint" "digital_marketing_ssm" {
  vpc_id              = data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.ssm"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.digital_marketing_vpce_sg.id]
  subnet_ids          = values(data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_endpoint_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-ssm"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-ssm"
    }
  )
}


###################
# Create VPC Endpoint for accessing Secrets Manager from VPC
###################

resource "aws_vpc_endpoint" "digital_marketing_secrets_mgr" {
  vpc_id              = data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.secretsmanager"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.digital_marketing_vpce_sg.id]
  subnet_ids          = values(data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_endpoint_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-secrets-mgr"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-secrets-mgr"
    }
  )
}

###################
#Create VPC Endpoint for accessing ECR API from VPC
###################

resource "aws_vpc_endpoint" "digital_marketing_ecr_api" {
  vpc_id              = data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.ecr.api"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.digital_marketing_vpce_sg.id]
  subnet_ids          = values(data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_endpoint_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-ecr-api"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-ecr-api"
    }
  )
}

###################
# Create VPC Endpoint for accessing ECR DKR from VPC
###################
resource "aws_vpc_endpoint" "digital_marketing_ecr_dkr" {
  vpc_id              = data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.ecr.dkr"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.digital_marketing_vpce_sg.id]
  subnet_ids          = values(data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_endpoint_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-ecr-dkr"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-ecr-dkr"
    }
  )
}

###################
# Create VPC Endpoint for accessing CloudWatch from VPC
###################

resource "aws_vpc_endpoint" "digital_marketing_cloudwatch" {
  vpc_id              = data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.logs"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.digital_marketing_vpce_sg.id]
  subnet_ids          = values(data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_endpoint_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-cloudwatch-logs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-cloudwatch-logs"
    }
  )
}
