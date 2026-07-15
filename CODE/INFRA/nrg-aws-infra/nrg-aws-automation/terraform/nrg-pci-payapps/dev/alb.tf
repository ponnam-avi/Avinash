resource "aws_lb" "pci_dev" {
  name               = "${local.ccoe_naming_standards.site}-alb-${local.environment}-${local.brand}-payapps"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [data.terraform_remote_state.pci_dev_infrastructure_workspace.outputs.vpc_default_security_group_id]
  subnets            = [data.terraform_remote_state.pci_dev_infrastructure_workspace.outputs.public_dmz_subnets["us-east-1a"],data.terraform_remote_state.pci_dev_infrastructure_workspace.outputs.public_dmz_subnets["us-east-1b"],data.terraform_remote_state.pci_dev_infrastructure_workspace.outputs.public_dmz_subnets["us-east-1c"],data.terraform_remote_state.pci_dev_infrastructure_workspace.outputs.public_dmz_subnets["us-east-1d"]]

  enable_deletion_protection = true

tags = merge(local.common_tags, {
        Name           = "${local.common_name_prefix}-alb"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-alb"
    })
  
}

####################
# AWS TLS certificate for the private Route53 zone of the ECS load balancer
####################
resource "aws_acm_certificate" "pci_dev_alb_certificate" {
  for_each      = local.public_api_gateways_external
  domain_name       = "${each.value}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-alb-certificate"
      OWResourceName = "${local.common_name_prefix}-alb-certificate"
    }
  )
}

####################
# AWS TLS certificate validation for the private Route53 zone of the ECS load balancer
####################
resource "aws_acm_certificate_validation" "pci_dev_alb_certificate_validation" {
  for_each      = local.public_api_gateways_external
  certificate_arn = aws_acm_certificate.pci_dev_alb_certificate[each.value].arn

  timeouts {
    create = "5m"
  }
}