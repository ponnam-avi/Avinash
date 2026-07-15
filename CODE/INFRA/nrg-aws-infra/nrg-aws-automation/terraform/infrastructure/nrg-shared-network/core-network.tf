####################
# Create VPC
####################
resource "aws_vpc" "nrg_shared_vpc" {
  cidr_block           = local.vpc_options.vpc_cidr_block
  instance_tenancy     = local.vpc_options.instance_tenancy
  enable_dns_support   = local.vpc_options.enable_dns_support
  enable_dns_hostnames = local.vpc_options.enable_dns_hostnames

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc"
  })
}

####################
## Create security group for DNS resolvers
####################
resource "aws_security_group" "internal_dns_securitygroup" {
  name        = "${local.brand}-${local.project}-dns-${local.environment}"
  description = "Internal DNS Security Group"
  vpc_id      = aws_vpc.nrg_shared_vpc.id

  ingress {
    description = "Allow DNS traffic from 10.0.0.0/8 NRG on-premise network"
    from_port   = 53
    to_port     = 53
    protocol    = "tcp"
    cidr_blocks = [
      local.nrg_network_cidr
    ]
  }

  ingress {
    description = "Allow DNS traffic from 10.0.0.0/8 NRG on-premise network"
    from_port   = 53
    to_port     = 53
    protocol    = "udp"
    cidr_blocks = [
      local.nrg_network_cidr
    ]
  }

  ingress {
    description = "Allow SSH traffic from 10.0.0.0/8 NRG on-premise network"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"

    cidr_blocks = [
      local.nrg_network_cidr
    ]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-dns-sg"
  })
}

####################
# Create Transit Gateway subnets
####################
resource "aws_subnet" "transit_gateway" {
  for_each = local.core_network_subnets.transit_gateway

  vpc_id            = aws_vpc.nrg_shared_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-transit-gateway-${each.key}"
  })
}

####################
# Create DNS subnets
####################
resource "aws_subnet" "dns" {
  for_each = local.core_network_subnets.dns

  vpc_id            = aws_vpc.nrg_shared_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-dns-${each.key}"
  })
}

####################
# Create App subnets
####################
resource "aws_subnet" "app" {
  for_each = local.core_network_subnets.app

  vpc_id            = aws_vpc.nrg_shared_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-app-${each.key}"
  })
}

####################
## Create Transit Gateway
####################
resource "aws_ec2_transit_gateway" "tgw" {
  amazon_side_asn                 = local.transit_gateway.amazon_side_asn
  auto_accept_shared_attachments  = local.transit_gateway.auto_accept_shared_attachments
  default_route_table_association = local.transit_gateway.default_route_table_association
  default_route_table_propagation = local.transit_gateway.default_route_table_propagation
  description                     = local.transit_gateway.description
  dns_support                     = local.transit_gateway.dns_support
  vpn_ecmp_support                = local.transit_gateway.vpn_ecmp_support

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-transit-gateway"
  })
}

####################
## Create Direct Connect Gateway Association Proposal for Direct Energy DCX
####################
resource "aws_dx_gateway_association_proposal" "de_dx_gw_assoc_proposal" {
  dx_gateway_id               = local.direct_energy_direct_connect.dx_gateway_id
  dx_gateway_owner_account_id = local.direct_energy_direct_connect.dx_account_id
  associated_gateway_id       = aws_ec2_transit_gateway.tgw.id
  allowed_prefixes = [
    local.transit_gateway_prefix_list.network_10_124_128_0_17.cidr,
    local.transit_gateway_prefix_list.network_10_125_0_0_16.cidr,
    local.transit_gateway_prefix_list.network_10_126_0_0_16.cidr,
    local.transit_gateway_prefix_list.network_10_127_192_0_19.cidr,
    local.transit_gateway_prefix_list.network_10_127_224_0_20.cidr,
    local.transit_gateway_prefix_list.network_10_127_240_0_21.cidr,
    local.transit_gateway_prefix_list.network_10_127_248_0_24.cidr,
    local.transit_gateway_prefix_list.network_10_127_249_0_24.cidr,
    local.transit_gateway_prefix_list.network_10_127_250_0_24.cidr,
    local.transit_gateway_prefix_list.network_10_127_251_0_24.cidr
  ]
}

####################
## Get Data Reference to Transit Gateway Direct Connect Attachment
####################
data "aws_ec2_transit_gateway_dx_gateway_attachment" "tga_dcx" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id
  dx_gateway_id      = local.direct_energy_direct_connect.dx_gateway_id
}

####################
## Create Transit Gateway Shared DCX Routing Table 
####################
resource "aws_ec2_transit_gateway_route_table" "shared_services_dcx_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-shared-dcx-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to DCX Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "tg_dcx" {
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_dx_gateway_attachment.tga_dcx.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_dcx_route_table.id
}

####################
## Create Customer Gateway
####################
resource "aws_customer_gateway" "skybox" {
  bgp_asn    = 65000
  ip_address = local.nrg_vpn_device_ip_address["sky-exco-fw"]
  type       = "ipsec.1"

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-customer-gateway"
  })
}

####################
## Create VPN Connection
####################
resource "aws_vpn_connection" "tg_vpn" {
  transit_gateway_id  = aws_ec2_transit_gateway.tgw.id
  customer_gateway_id = aws_customer_gateway.skybox.id
  type                = aws_customer_gateway.skybox.type
  static_routes_only  = true

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-vpn-connection"
  })
}

####################
## Get Data Reference to Transit Gateway VPN Attachment
####################
data "aws_ec2_transit_gateway_vpn_attachment" "tga_vpn" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id
  vpn_connection_id  = aws_vpn_connection.tg_vpn.id
}

####################
## Create Transit Gateway Shared VPN Routing Table 
####################
resource "aws_ec2_transit_gateway_route_table" "shared_services_vpn_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-shared-vpn-route-table"
  })
}

####################
## Create Transit Gateway Route Table Association to VPN Transit Gateway Attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "tg_vpn" {
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
}

####################
## Create Static Route back to Shared Network VPC from VPN in Shared Service Transit Gateway Route Table
####################
# resource "aws_ec2_transit_gateway_route" "nrg_shared_network_rt_to_vpc" {
#   destination_cidr_block         = aws_vpc.nrg_shared_vpc.cidr_block
#   transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.tgw.id
#   transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_vpn_route_table.id
# }

####################
## Create Static Route back to VPC from DCX in Shared Service DCX Route Table
####################
############
############ NEEDS TO BE ADDED BACK INTO CODEBASE - COMMENTING OUT TO UNBLOCK PIPELINE  
############ THIS RESOURCE WILL NOT BE MANAGED BY TERRAFORM UNTIL ADDED
############
####################
# resource "aws_ec2_transit_gateway_route" "nrg_shared_network_rt_from_dcx" {
#   destination_cidr_block         = aws_vpc.nrg_shared_vpc.cidr_block
#   transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.tgw.id
#   transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.shared_services_dcx_route_table.id
# }

####################
## Create Transit Gateway Routing Table for Shared-Network VPC
####################
resource "aws_ec2_transit_gateway_route_table" "nrg_shared_ntwk_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-shared-vpc-route-table"
  })
}

####################
## Create Static Route back to On-Premise Network from Shared-Network VPC via VPN Tunnel
####################
# resource "aws_ec2_transit_gateway_route" "nrg_shared_network_rt_to_vpn" {
#   destination_cidr_block         = "0.0.0.0/0"
#   transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_vpn_attachment.tga_vpn.id
#   transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_shared_ntwk_vpc_route_table.id
# }

####################
## Create Static Route back to On-Premise Network from Shared-Network VPC via Direct Connect
####################
resource "aws_ec2_transit_gateway_route" "nrg_shared_network_rt_to_dcx" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = data.aws_ec2_transit_gateway_dx_gateway_attachment.tga_dcx.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.nrg_shared_ntwk_vpc_route_table.id
}

####################
## Create Transit Gateway Resource Share for the NRG Shared Network account 
####################
resource "aws_ram_resource_share" "shared_network_transit_gateway" {
  name                      = "${replace(local.account, "_", "-")}-tgw-resource-share"
  allow_external_principals = false

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-resource-share"
  })
}

####################
## Create Resource Share Association for NRG Shared Network transit gateway
####################
resource "aws_ram_resource_association" "transit_gateway" {
  resource_arn       = aws_ec2_transit_gateway.tgw.arn
  resource_share_arn = aws_ram_resource_share.shared_network_transit_gateway.arn
}

####################
## Create Transit Gateway VPC Attachment
####################
resource "aws_ec2_transit_gateway_vpc_attachment" "tgw" {
  subnet_ids                                      = [for subnet in aws_subnet.transit_gateway : subnet.id]
  transit_gateway_id                              = aws_ec2_transit_gateway.tgw.id
  vpc_id                                          = aws_vpc.nrg_shared_vpc.id
  appliance_mode_support                          = "disable"
  dns_support                                     = "enable"
  transit_gateway_default_route_table_association = false
  transit_gateway_default_route_table_propagation = false

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-tgw-attachment"
  })
}

####################
## Update Default Route Table with transit gateway route for default route & set tags
####################
resource "aws_default_route_table" "nrg_shared_default" {
  default_route_table_id = aws_vpc.nrg_shared_vpc.default_route_table_id

  route {
    cidr_block         = "0.0.0.0/0"
    transit_gateway_id = aws_ec2_transit_gateway.tgw.id
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-vpc-default-route-table"
  })

  depends_on = [aws_ec2_transit_gateway_vpc_attachment.tgw]
}
