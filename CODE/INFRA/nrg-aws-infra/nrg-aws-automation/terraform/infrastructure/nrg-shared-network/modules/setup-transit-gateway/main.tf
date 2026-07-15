###################
## Create Transit Gateway VPC Attachment
## <site>-tga-<accountname>-<default/transit>
####################
resource "aws_ec2_transit_gateway_vpc_attachment" "tgw" {
  subnet_ids             = var.transit_gateway_subnets
  transit_gateway_id     = var.tgw_id
  vpc_id                 = var.vpc_id
  appliance_mode_support = "disable"
  dns_support            = "enable"

  tags = merge(var.common_tags, {
    Name = "${var.common_name_prefix}-transit-gateway-attachment"
  })
}

####################
## Update Default Route Table with transit gateway route for default route
#################### 
resource "aws_route" "r" {
  route_table_id         = var.vpc_default_route_table_id
  destination_cidr_block = var.egress_route_tgw ? "0.0.0.0/0" : "10.0.0.0/8"
  transit_gateway_id     = var.tgw_id
}
