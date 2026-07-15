provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_business_oam_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_business_oam_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network-core Workspace
####################
data "terraform_remote_state" "nrg_shared_network_core_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}

####################
# Invoke Module to create WAF
####################
module "business_oam_waf_stage" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}"
  common_tags        = local.common_tags
  description        = "NRG Business OAM stage WAF ACL"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses       = data.terraform_remote_state.nrg_shared_network_core_infrastructure_workspace.outputs.waf_nrg_ip_list
}
