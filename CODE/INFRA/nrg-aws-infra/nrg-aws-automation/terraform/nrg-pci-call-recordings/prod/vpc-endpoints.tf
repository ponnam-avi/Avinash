###################
# Create VPC Endpoint for accessing AWS Datasync service from VPC
###################
resource "aws_vpc_endpoint" "nrg_pci_aws_datasync_vpc_endpoint" {
  vpc_id              = data.terraform_remote_state.infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.datasync"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.aws_datasync_agent_sg.id]
  subnet_ids          = values(data.terraform_remote_state.infrastructure_workspace.outputs.pci_vpcendpoint_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-datasync"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-datasync"
    }
  )
}

data "aws_network_interface" "nrg_pci_aws_datasync_vpc_endpoint_interface" {
  id = tolist(aws_vpc_endpoint.nrg_pci_aws_datasync_vpc_endpoint.network_interface_ids)[0]
}

####################
# Create VPC Endpoint for accessing Private API Gateway from VPC
####################
resource "aws_vpc_endpoint" "nrg_pci_prod_private_api_gw_vpc_endpoint" {
  vpc_id              = data.terraform_remote_state.infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.execute-api"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.aws_datasync_agent_sg.id]
  subnet_ids          = values(data.terraform_remote_state.infrastructure_workspace.outputs.pci_vpcendpoint_subnets)

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc-endpoint-private-api-gw"
	OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-private-api-gw"
  })
}

###################
# Create VPC Endpoint for accessing S3 private buckets from VPC
###################
resource "aws_vpc_endpoint" "nrg_pci_prod_s3_vpc_endpoint" {
  vpc_id            = data.terraform_remote_state.infrastructure_workspace.outputs.vpc_id
  service_name      = "com.amazonaws.${local.aws_region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [data.terraform_remote_state.infrastructure_workspace.outputs.vpc_default_route_table_id]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-s3"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-s3"
    }
  )
}