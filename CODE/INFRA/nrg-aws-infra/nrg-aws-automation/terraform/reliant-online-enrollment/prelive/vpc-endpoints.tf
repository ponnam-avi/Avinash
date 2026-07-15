####################
# Create VPC Endpoint for accessing S3 private buckets from VPC
####################
# resource "aws_vpc_endpoint" "reliant_prelive_s3" {
#   vpc_id            = data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.vpc_id
#   service_name      = "com.amazonaws.${local.aws_region}.s3"
#   vpc_endpoint_type = "Gateway"
#   route_table_ids   = [data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.vpc_default_route_table_id]

#   tags = merge(
#     local.common_tags,
#     {
#       Name           = "${local.common_name_prefix}-vpc-endpoint-s3"
#       OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-s3"
#     }
#   )
# }

####################
# Create VPC Endpoint for accessing DynamoDB from VPC
####################
resource "aws_vpc_endpoint" "reliant_prelive_dynamodb" {
  vpc_id            = data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.vpc_id
  service_name      = "com.amazonaws.${local.aws_region}.dynamodb"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.vpc_default_route_table_id]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-dynamodb"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-dynamodb"
    }
  )
}

####################
# Create VPC Endpoint for accessing SSM Parameter Store from VPC
####################
resource "aws_vpc_endpoint" "reliant_prelive_ssm" {
  vpc_id              = data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.ssm"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.oe_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.oe_app_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-ssm"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-ssm"
    }
  )
}


####################
# Create VPC Endpoint for accessing Secrets Manager from VPC
####################
resource "aws_vpc_endpoint" "reliant_prelive_secrets_mgr" {
  vpc_id              = data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.secretsmanager"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.oe_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.oe_app_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-secrets-mgr"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-secrets-mgr"
    }
  )
}

####################
# Create VPC Endpoint for accessing SQS from VPC
####################
resource "aws_vpc_endpoint" "reliant_prelive_sqs" {
  vpc_id              = data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.sqs"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.oe_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.oe_app_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-sqs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-sqs"
    }
  )
}

####################
# Create VPC Endpoint for accessing SNS from VPC
####################
resource "aws_vpc_endpoint" "reliant_prelive_sns" {
  vpc_id              = data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.sns"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.oe_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.oe_app_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-sns"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-sns"
    }
  )
}
