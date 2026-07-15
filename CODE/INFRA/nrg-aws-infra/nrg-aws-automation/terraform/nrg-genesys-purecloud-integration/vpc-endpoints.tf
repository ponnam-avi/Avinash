####################
# Create VPC Endpoint for accessing S3 private buckets from VPC
####################
/* resource "aws_vpc_endpoint" "nrg_pci_prod_s3" {
  vpc_id            = data.terraform_remote_state.nrg_pci_prod_infrastructure_workspace.outputs.vpc_id
  service_name      = "com.amazonaws.${local.aws_region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [data.terraform_remote_state.nrg_pci_prod_infrastructure_workspace.outputs.vpc_default_route_table_id]

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc-endpoint-s3"
  })
} */

####################
# Create VPC Endpoint for accessing S3 from On-Prem via VPC Endpoint & Private Link
####################
resource "aws_vpc_endpoint" "nrg_pci_prod_s3_interface" {
  vpc_id              = data.terraform_remote_state.nrg_pci_prod_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${local.aws_region}.s3"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = false
  security_group_ids  = [aws_security_group.nrg_pci_prod_genesys_purecloud.id]
  subnet_ids          = values(data.terraform_remote_state.nrg_pci_prod_infrastructure_workspace.outputs.genesys_app_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-if-endpoint-s3"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-if-endpoint-s3"
    }
  )
}
