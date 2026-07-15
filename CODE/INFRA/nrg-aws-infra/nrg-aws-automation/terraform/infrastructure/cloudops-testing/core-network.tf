####################
# Create VPC
####################
resource "aws_vpc" "cloudops_testing_vpc" {
  cidr_block           = local.vpc_options.vpc_cidr_block
  instance_tenancy     = local.vpc_options.instance_tenancy
  enable_dns_support   = local.vpc_options.enable_dns_support
  enable_dns_hostnames = local.vpc_options.enable_dns_hostnames

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-vpc"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc"
    }
  )
}

####################
# Create Transit Gateway subnets
####################
resource "aws_subnet" "transit_gateway" {
  for_each = local.core_network_subnets.transit_gateway

  vpc_id            = aws_vpc.cloudops_testing_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-transit-gateway-${each.key}"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-transit-gateway"
    }
  )
}

####################
# Create AZ1a subnets
####################
resource "aws_subnet" "az1a" {
  for_each = local.core_network_subnets.az1a

  vpc_id            = aws_vpc.cloudops_testing_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-az1a-${each.key}"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-az1a"
    }
  )
}

####################
# Create AZ1b subnets
####################
resource "aws_subnet" "az1b" {
  for_each = local.core_network_subnets.az1b

  vpc_id            = aws_vpc.cloudops_testing_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-az1b-${each.key}"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-az1b"
    }
  )
}

####################
# Create spare subnets
####################
resource "aws_subnet" "spare" {
  for_each = local.core_network_subnets.spare

  vpc_id            = aws_vpc.cloudops_testing_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-spare-${each.key}"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-spare"
    }
  )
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
  #vpn_ecmp_support                = local.transit_gateway.vpn_ecmp_support

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-transit-gateway"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-transit-gateway"
    }
  )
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
## Create Transit Gateway Routing Table for Shared-Network VPC
####################
resource "aws_ec2_transit_gateway_route_table" "cloudops_testing_vpc_route_table" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-tgw-cloudops-testing-vpc-route-table"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-transit-gateway"
    }
  )
}

####################
## Create Transit Gateway Routing Table association
## to Shared-Network VPC / TGW attachment
####################
resource "aws_ec2_transit_gateway_route_table_association" "tg_vpc" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.tgw.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.cloudops_testing_vpc_route_table.id
}

####################
## Create Transit Gateway Resource Share for the CoudOps Testing Shared Network account 
####################
resource "aws_ram_resource_share" "cloudops_testing_transit_gateway" {
  name                      = "${replace(local.account, "_", "-")}-tgw-resource-share"
  allow_external_principals = false

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-tgw-resource-share"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-transit-gateway"
    }
  )
}

####################
## Create Resource Share Association for CoudOps Testing Shared Network transit gateway
####################
resource "aws_ram_resource_association" "transit_gateway" {
  resource_arn       = aws_ec2_transit_gateway.tgw.arn
  resource_share_arn = aws_ram_resource_share.cloudops_testing_transit_gateway.arn
}

####################
## Create Transit Gateway VPC Attachment
####################
resource "aws_ec2_transit_gateway_vpc_attachment" "tgw" {
  subnet_ids                                      = [for subnet in aws_subnet.transit_gateway : subnet.id]
  transit_gateway_id                              = aws_ec2_transit_gateway.tgw.id
  vpc_id                                          = aws_vpc.cloudops_testing_vpc.id
  appliance_mode_support                          = "disable"
  dns_support                                     = "enable"
  transit_gateway_default_route_table_association = false
  transit_gateway_default_route_table_propagation = false

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-tgw-attachment"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-transit-gateway"
    }
  )
}

####################
## Update Default Route Table with transit gateway route for default route & set tags
####################
resource "aws_default_route_table" "cloudops_testing_default" {
  default_route_table_id = aws_vpc.cloudops_testing_vpc.default_route_table_id

  route {
    cidr_block         = "0.0.0.0/0"
    transit_gateway_id = aws_ec2_transit_gateway.tgw.id
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-vpc-default-route-table"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-transit-gateway"
    }
  )

  depends_on = [aws_ec2_transit_gateway_vpc_attachment.tgw]
}