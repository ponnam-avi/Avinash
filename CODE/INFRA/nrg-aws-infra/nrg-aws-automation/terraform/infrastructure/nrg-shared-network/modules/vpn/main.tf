####################
## Create Customer Gateway
####################
resource "aws_customer_gateway" "main" {
  bgp_asn    = 65000
  ip_address = var.customer_gateway_external_ip
  type       = "ipsec.1"

  tags = {
    Name        = "${var.aws_account}_customer_gateway"
    Environment = title(var.tag_environment_name)
    Application = "Network"
  }
}

####################
## Create Virtual Private Gateway
####################
resource "aws_vpn_gateway" "vpn_gw" {
  vpc_id = var.vpc_id

  tags = {
    Name        = "${var.aws_account}_vpn_gateway"
    Environment = title(var.tag_environment_name)
    Application = "Network"
  }
}

####################
## Create VPN Connection
####################
resource "aws_vpn_connection" "main" {
  vpn_gateway_id      = aws_vpn_gateway.vpn_gw.id
  customer_gateway_id = aws_customer_gateway.main.id
  type                = "ipsec.1"
  static_routes_only  = true

  tags = {
    Name        = "${var.aws_account}_vpn_connection"
    Environment = title(var.tag_environment_name)
    Application = "Network"
  }
}

####################
## Create Static Routes for VPN Connection
####################
resource "aws_vpn_connection_route" "office" {
  count = length(var.office_network_cidrs)

  destination_cidr_block = var.office_network_cidrs[count.index]
  vpn_connection_id      = aws_vpn_connection.main.id
}

####################
## Create Routing Table Entries for VPN Connection
####################
resource "aws_vpn_gateway_route_propagation" "main" {
  count = length(var.route_table_ids)

  vpn_gateway_id = aws_vpn_gateway.vpn_gw.id
  route_table_id = var.route_table_ids[count.index]
}
