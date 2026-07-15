###################
# Create VPC Endpoint for accessing Secrets Manager from VPC
###################
resource "aws_vpc_endpoint" "nrg_pci_secretsmanger_vpc_endpoint" {
  vpc_id            = data.terraform_remote_state.pci_prod_infrastructure_workspace.outputs.vpc_id
  service_name      = "com.amazonaws.${local.aws_region}.secretsmanager"
  vpc_endpoint_type = "Interface"
  private_dns_enabled = true
  security_group_ids  = [aws_security_group.paycc_app_sg.id]
  subnet_ids          = values(data.terraform_remote_state.pci_prod_infrastructure_workspace.outputs.pci_vpcendpoint_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-secretsmanager"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-secretsmanager"
    }
  )
}