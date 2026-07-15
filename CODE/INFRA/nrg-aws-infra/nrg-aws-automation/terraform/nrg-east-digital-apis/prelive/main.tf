####################
# Get handle do account canonical user id
####################
data "aws_canonical_user_id" "current" {}

####################
# Get Terraform State from infrastructure-nrg-east-prelive Workspace
####################
data "terraform_remote_state" "nrg_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-east-prelive"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-prelive"
    }
  }
}

#####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
#####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_core_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}

data "terraform_remote_state" "nrg_east_mynrgapp_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-east-mynrgapp-prelive"
    }
  }
}


####################
# Get reference to VPC from Terraform Cloud state
#
# Note: vpc_id is used throughout project
####################
data "aws_vpc" "nrg_vpc" {
  id = data.terraform_remote_state.nrg_infrastructure_workspace.outputs.vpc_id
}

####################
# Invoke Module to create WAF for API Gateways
####################
module "api_gw_waf" {
  count = length(local.public_api_gateways) > 0 ? 1 : 0
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-apigw"
  common_tags        = local.common_tags
  description        = "API Gateway WAF ACL for ${local.app_display_name} APIs"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.waf_nrg_ip_list, ["10.0.0.0/8"]
  )
}

module "digital_public_api_gateways" {
    source = "app.terraform.io/nrg-digital/digital-rest-api-gateway-regional/aws"

    for_each = local.public_api_gateways
    api_gw_name = "${local.common_name_prefix}-${each.value}-apigw"
    api_gw_tags = merge(local.common_tags,{
        Name           = "${local.common_name_prefix}-${each.value}-apigw"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw"
    })
    api_gw_domain_name = "${each.value}.${local.zone_prefix}.${local.root_domain}"
    api_gw_domain_tags = merge(local.common_tags, {
        Name           = "${local.common_name_prefix}-${each.value}-apigw-custom-domain"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw-custom-domain"
    })
    zone_id = "${local.private_zone_id}"
    cert_domain_name = "${each.value}.${local.zone_prefix}.${local.root_domain}"
    api_gw_cert_tags = merge(local.common_tags,{
        Name           = "${local.common_name_prefix}-${each.value}-apigw-cert"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw-cert"
    })
}

# Set Resource Policy on AWS Private API Gateway
####################
resource "aws_api_gateway_rest_api_policy" "digital_east_private_api_gateways" {
  for_each = local.private_api_gateways
  rest_api_id = aws_api_gateway_rest_api.digital_east_private_api_gateways[each.value].id
  policy      = data.aws_iam_policy_document.digital_east_private_api_gw_policy_doc.json
}
resource "aws_api_gateway_rest_api" "digital_east_private_api_gateways" {
    for_each = local.private_api_gateways
    name = "${local.common_name_prefix}-${replace(each.value, "-api","-private-api")}-apigw"

    endpoint_configuration {
      types            = ["PRIVATE"]
      vpc_endpoint_ids = [local.api_gw_vpc_endpoint_id]
    }

    tags =  merge(local.common_tags,{
      Name           = "${local.common_name_prefix}-${each.value}-apigw"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw"
  })
}

