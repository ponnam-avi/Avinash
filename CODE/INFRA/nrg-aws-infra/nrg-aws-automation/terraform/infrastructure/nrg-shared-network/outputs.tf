####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the Shared VPC in Shared Services Account"
  value       = aws_vpc.nrg_shared_vpc.id
}

output "vpc_default_route_table_id" {
  description = "The ID of the route table created by default on VPC creation"
  value       = aws_vpc.nrg_shared_vpc.default_route_table_id
}

output "vpc_cidr_block" {
  description = "The CIDR of the VPC"
  value       = aws_vpc.nrg_shared_vpc.cidr_block
}

output "ec2_transit_gateway_route_table_id" {
  description = "ec2_transit_gateway_route_table_id"
  value       = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
}

output "ec2_transit_gateway_dxc_route_table_id" {
  description = "ec2_transit_gateway_dcx_route_table_id"
  value       = aws_ec2_transit_gateway_route_table.shared_services_dcx_route_table.id
}

output "ec2_transit_gateway_vpn_id" {
  description = "ec2_transit_gateway_vpn_id"
  value       = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
}

output "ec2_transit_gateway_dcx_id" {
  description = "ec2_transit_gateway_dcx_id"
  value = data.aws_ec2_transit_gateway_dx_gateway_attachment.tga_dcx.id
}

output "shared_network_transit_gateway_arn" {
  description = "shared_network_transit_gateway_arn"
  value       = aws_ram_resource_share.shared_network_transit_gateway.arn
}

output "on_premise_domains_forwarders_rule" {
  description = "on_premise_domains_forwarders_rule"
  value       = aws_route53_resolver_rule.on_premise_domains_forwarders_rule
}

output "aws_domain_inbound_rule_id" {
  description = "aws_domain_inbound_rule_id"
  value       = aws_route53_resolver_rule.aws_domain_inbound_rule.id
}

output "shared_network_route53_arn" {
  description = "shared_network_route53_arn"
  value       = aws_ram_resource_share.shared_network_route53.arn
}


####################
# Output Transit Gateway
####################
output "transit_gateway" {
  description = "Transit Gateway"
  value       = aws_ec2_transit_gateway.tgw.id
}

####################
# Output DNS Info
####################
output "dns_inboud_resolver_ip_addresses" {
  description = "Map of Inbound DNS Resolver IP Addresses"
  value       = aws_route53_resolver_endpoint.r53_resolver_inbound_endpoint.ip_address
}

output "dns_outboud_resolver_ip_addresses" {
  description = "Map of Outbound DNS Resolver IP Addresses"
  value       = aws_route53_resolver_endpoint.r53_resolver_outbound_endpoint.ip_address
}

####################
# Output List of NRG Domain Controllers
####################
output "nrg_domain_controllers" {
  description = "Map of NRG Domain controllers used for DNS and AD integration"
  value       = local.domain_controllers_map
}

####################
# Output List of NRG Network IPs to use in projects when building WAF ACL Managed IP Lists
####################
output "waf_nrg_ip_list" {
  description = "List of NRG public IPs for setting WAF ACL Managed IP List"
  value       = concat(local.nrg_ip_list.nrg_public_ips, local.nrg_ip_list.iboss_public_ips, local.nrg_ip_list.silverline_f5_ip_ranges, local.nrg_ip_list.zscaler_public_ips)
}

####################
# Output App Subnets
####################
output "nrg_app_subnets" {
  description = "Map of App subnets availability zones with subnet ID"
  value       = { for subnet in aws_subnet.app : subnet.availability_zone => subnet.id }
}

####################
# Output DNS Zone Record Info for each account
####################
output "nrg_shared_network_private_zone_id" {
  description = "Zone ID of the NRG Shared Network private hosted zone"
  value       = aws_route53_zone.nrg_shared_network_private.zone_id
}

output "cni_dev_private_zone_id" {
  description = "Zone ID of the CNI Dev private hosted zone"
  value       = aws_route53_zone.cni_dev_private.zone_id
}

output "cni_stage_private_zone_id" {
  description = "Zone ID of the CNI Stage private hosted zone"
  value       = aws_route53_zone.cni_stage_private.zone_id
}

output "cni_prod_private_zone_id" {
  description = "Zone ID of the CNI Prod private hosted zone"
  value       = aws_route53_zone.cni_prod_private.zone_id
}

output "ee_dev_private_zone_id" {
  description = "Zone ID of the EE Dev private hosted zone"
  value       = aws_route53_zone.ee_dev_private.zone_id
}

output "ee_stage_private_zone_id" {
  description = "Zone ID of the EE stage private hosted zone"
  value       = aws_route53_zone.ee_stage_private.zone_id
}

output "ee_prod_private_zone_id" {
  description = "Zone ID of the EE prod private hosted zone"
  value       = aws_route53_zone.ee_prod_private.zone_id
}

output "gmd_dev_private_zone_id" {
  description = "Zone ID of the GMD Dev private hosted zone"
  value       = aws_route53_zone.gmd_dev_private.zone_id
}

output "nei_dev_private_zone_id" {
  description = "Zone ID of the NEI Dev private hosted zone"
  value       = aws_route53_zone.nei_dev_private.zone_id
}

output "nei_prod_private_zone_id" {
  description = "Zone ID of the NEI Prod private hosted zone"
  value       = aws_route53_zone.nei_stage_private.zone_id
}

output "nei_stage_private_zone_id" {
  description = "Zone ID of the NEI Stage private hosted zone"
  value       = aws_route53_zone.nei_stage_private.zone_id
}

output "nrg_datalake_dev_private_zone_id" {
  description = "Zone ID of the NRG Datalake Dev private hosted zone"
  value       = aws_route53_zone.nrg_datalake_dev_private.zone_id
}

output "nrg_datalake_prod_private_zone_id" {
  description = "Zone ID of the NRG Datalake Prod private hosted zone"
  value       = aws_route53_zone.nrg_datalake_prod_private.zone_id
}

output "nrg_datalake_sandbox_private_zone_id" {
  description = "Zone ID of the NRG Datalake Sandbox private hosted zone"
  value       = aws_route53_zone.nrg_datalake_sandbox_private.zone_id
}

output "nrg_datalake_stage_private_zone_id" {
  description = "Zone ID of the NRG Datalake Stage private hosted zone"
  value       = aws_route53_zone.nrg_datalake_stage_private.zone_id
}

output "nrg_dev_private_zone_id" {
  description = "Zone ID of the NRG Dev private hosted zone"
  value       = aws_route53_zone.nrg_dev_private.zone_id
}

output "nrg_pci_prod_private_zone_id" {
  description = "Zone ID of the NRG PCI PROD private hosted zone"
  value       = aws_route53_zone.nrg_pci_prod_private.zone_id
}

output "nrg_prod_private_zone_id" {
  description = "Zone ID of the NRG Prod private hosted zone"
  value       = aws_route53_zone.nrg_prod_private.zone_id
}

output "nrg_sandbox_private_zone_id" {
  description = "Zone ID of the NRG Sandbox private hosted zone"
  value       = aws_route53_zone.nrg_sandbox_private.zone_id
}

output "nrg_stage_private_zone_id" {
  description = "Zone ID of the NRG Stage private hosted zone"
  value       = aws_route53_zone.nrg_stage_private.zone_id
}

output "reliant_dev_private_zone_id" {
  description = "Zone ID of the Reliant Dev private hosted zone"
  value       = aws_route53_zone.reliant_dev_private.zone_id
}

output "reliant_prelive_private_zone_id" {
  description = "Zone ID of the Reliant Prelive private hosted zone"
  value       = aws_route53_zone.reliant_prelive_private.zone_id
}

output "reliant_prod_private_zone_id" {
  description = "Zone ID of the Reliant Prod private hosted zone"
  value       = aws_route53_zone.reliant_prod_private.zone_id
}

output "reliant_stage_private_zone_id" {
  description = "Zone ID of the Reliant Stage private hosted zone"
  value       = aws_route53_zone.reliant_stage_private.zone_id
}

output "nrg_sap_finance_private_zone_id" {
  description = "Zone ID of the NRG SAP Finance private hosted zone"
  value       = aws_route53_zone.nrg_sap_finance_private.zone_id
}

output "nrg_virtualdesktop_dr_private_zone_id" {
  description = "Zone ID of the NRG Virtual Desktop DR private hosted zone"
  value       = aws_route53_zone.nrg_virtualdesktop_dr_private.zone_id
}

/********** NE Retail Accounts ***********/
output "ne_retail_dev_private_zone_id" {
  description = "Zone ID of ne_retail_dev private hosted zone"
  value       = aws_route53_zone.ne_retail_dev_private.zone_id
}
output "ne_retail_stage_private_zone_id" {
  description = "Zone ID of ne_retail_stage private hosted zone"
  value       = aws_route53_zone.ne_retail_stage_private.zone_id
}
output "ne_retail_prod_private_zone_id" {
  description = "Zone ID of ne_retail_prod private hosted zone"
  value       = aws_route53_zone.ne_retail_prod_private.zone_id
}

/********** DEHQ Accounts ***********/
output "nrg_dehq_dev_private_zone_id" {
  description = "Zone ID of ne_retail_dev private hosted zone"
  value       = aws_route53_zone.nrg_dehq_dev_private.zone_id
}
output "nrg_dehq_stage_private_zone_id" {
  description = "Zone ID of nrg_dehq_stage private hosted zone"
  value       = aws_route53_zone.nrg_dehq_stage_private.zone_id
}

output "nrg_dehq_env_private_zone_id" {
  description = "Zone ID of nrg_dehq_env private hosted zone"
  value       = aws_route53_zone.nrg_dehq_prod_private.zone_id
}
/********** NRG Archive Accounts ***********/
output "nrg_archive_private_zone_id" {
  description = "Zone ID of nrg_archive private hosted zone"
  value       = aws_route53_zone.nrg_archive_private.zone_id
}
/********** NRG Core Identity Account ***********/
output "nrg_core_identity_private_zone_id" {
  description = "Zone ID of nrg_core_identity private hosted zone"
  value       = aws_route53_zone.nrg_core_identity_private.zone_id
}
/********** NRG CCoE Governance Account ***********/
output "nrg_ccoe_governance_private_zone_id" {
  description = "Zone ID of nrg_ccoe_governance private hosted zone"
  value       = aws_route53_zone.nrg_ccoe_governance_private.zone_id
}
/********** NRG Homeprotection Dev  ***********/
output "homeprotection_dev_private_zone_id" {
  description = "Zone ID of homeprotection-dev private hosted zone"
  value       = aws_route53_zone.homeprotection_dev_private.zone_id
}

/********** NRG Homeprotection Stage ***********/
output "homeprotection_stage_private_zone_id" {
  description = "Zone ID of homeprotection-stage private hosted zone"
  value       = aws_route53_zone.homeprotection_stage_private.zone_id
}
/********** NRG Homeprotection Prod ***********/
output "homeprotection_prod_private_zone_id" {
  description = "Zone ID of homeprotection-prod private hosted zone"
  value       = aws_route53_zone.homeprotection_prod_private.zone_id
}
/********** NRG nrg-shared-infra Prod ***********/
output "nrg_shared_infra_prod_private_zone_id" {
  description = "Zone ID of nrg_shared_infra_prod private hosted zone"
  value       = aws_route53_zone.nrg_shared_infra_prod_private.zone_id
}
/********** NRG nrg-shared-infra Dev ***********/
output "nrg_shared_infra_dev_private_zone_id" {
  description = "Zone ID of nrg_shared_infra_dev private hosted zone"
  value       = aws_route53_zone.nrg_shared_infra_dev_private.zone_id
}
/*********** NRG cirro Dev ************/
output "cirro_dev_private_zone_id" {
  description = "Zone ID of cirro_dev private hosted zone"
  value       = aws_route53_zone.cirro_dev_private.zone_id
}
/*********** NRG cirro Stage ************/
output "cirro_stage_private_zone_id" {
  description = "Zone ID of cirro_stage private hosted zone"
  value       = aws_route53_zone.cirro_stage_private.zone_id
}
/*********** NRG cirro Prod ************/
output "cirro_prod_private_zone_id" {
  description = "Zone ID of cirro_prod private hosted zone"
  value       = aws_route53_zone.cirro_prod_private.zone_id
}
/*********** NRG terraform Dev ************/
/* TODO: Add output block below this for your new account id */
output "nrg_terraform_dev_private_zone_id" {
  description = "Zone ID of nrg_terraform_dev private hosted zone"
  value       = aws_route53_zone.nrg_terraform_dev_private.zone_id
}
/*********** NRG de-canada Dev ************/
output "de_canada_dev_private_zone_id" {
  description = "Zone ID of de_canada_dev private hosted zone"
  value       = aws_route53_zone.de_canada_dev_private.zone_id
}
/*********** NRG de-canada Prod ************/
output "de_canada_prod_private_zone_id" {
  description = "Zone ID of de_canada_prod private hosted zone"
  value       = aws_route53_zone.de_canada_prod_private.zone_id
}
/*********** NRG de-canada Prelive ************/
output "de_canada_prelive_private_zone_id" {
  description = "Zone ID of de_canada_prelive private hosted zone"
  value       = aws_route53_zone.de_canada_prelive_private.zone_id
}
/*********** NRG DE Datalake Tools Dev************/
output "de_datalake_tools_dev_private_zone_id" {
  description = "Zone ID of de_datalake_tools_dev private hosted zone"
  value       = aws_route53_zone.de_datalake_tools_dev_private.zone_id
}
/*********** NRG de-canada Prelive ************/
output "nrg_pci_dev_private_zone_id" {
  description = "Zone ID of nrg_pci_dev private hosted zone"
  value       = aws_route53_zone.nrg_pci_dev_private.zone_id
}

/*********** NRG NRG DE Datalake Tools Prod ************/
output "nrg_datalake_tools_prod_private_zone_id" {
  description = "Zone ID of nrg_datalake_tools_prod private hosted zone"
  value       = aws_route53_zone.nrg_datalake_tools_prod_private.zone_id
}

/*********** NRG PCI Stage************/
output "nrg_pci_stage_private_zone_id" {
  description = "Zone ID of nrg_pci_stage_prod private hosted zone"
  value       = aws_route53_zone.nrg_pci_stage_private.zone_id
}

/*********** NRG PCI prelive************/
output "nrg_pci_prelive_private_zone_id" {
  description = "Zone ID of nrg_pci_prelive_prod private hosted zone"
  value       = aws_route53_zone.nrg_pci_prelive_private.zone_id
}