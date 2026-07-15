####################
## Create Internet Gateway
####################

resource "aws_internet_gateway" "nrg_virtualdesktop_dr_gw" {
  vpc_id = aws_vpc.nrg_virtualdesktop_dr_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-gw-nrg-virtualdesktop-dr-vpc-gateway"
  })
}

####################
## Create Firewall Rule Group
####################
resource "aws_networkfirewall_rule_group" "nrg_virtualdesktop_dr_firewall_rule_group" {
  capacity = 1000
  name     = "${local.common_name_prefix}-firewall-virtualdesktop-dr-vpc-rule-group"
  type     = "STATELESS"
  rule_group {   
    rules_source {
      stateless_rules_and_custom_actions {
        stateless_rule {
          priority = 5
         rule_definition {
            actions = ["aws:pass"]
            match_attributes {
              source {
                address_definition = "158.81.200.241/32"
              }
              source {
                address_definition = "158.81.210.241/32"
              }
              source_port {
                from_port = 443
                to_port   = 443
              }
              source_port {
                from_port = 53
                to_port   = 53
              }
              source_port {
                from_port = 3009
                to_port   = 3009
              }                             
              destination {
                address_definition = aws_subnet.nrg_virtualdesktop_dr_dmz["us-east-1a"].cidr_block
              }
              destination_port {
                from_port = 443
                to_port   = 443
              }
              destination_port {
                from_port = 53
                to_port   = 53
              }
              destination_port {
                from_port = 3009
                to_port   = 3009
              }                            
              protocols = [6]                            
            }
          }
        }
      }
    }
  }
}

###################
## Create a firewall policy
###################
resource "aws_networkfirewall_firewall_policy" "nrg_virtualdesktop_dr_firewall_policy" {
  name = "${local.common_name_prefix}-firewall-policy-nrg-virtualdesktop-dr-policy"
  firewall_policy {
    stateless_default_actions = ["aws:drop"]
    stateless_fragment_default_actions = ["aws:drop"]
    stateless_rule_group_reference {
      priority     = 20
      resource_arn = aws_networkfirewall_rule_group.nrg_virtualdesktop_dr_firewall_rule_group.arn
    }
  }
}

###################
## Create the firewall
###################
resource "aws_networkfirewall_firewall" "nrg_virtualdesktop_dr_firewall" {
  firewall_policy_arn = aws_networkfirewall_firewall_policy.nrg_virtualdesktop_dr_firewall_policy.arn
  name                = "${local.common_name_prefix}-firewall-nrg-virtualdesktop-dr-firewall"
  vpc_id              = aws_vpc.nrg_virtualdesktop_dr_vpc.id
  subnet_mapping {
    subnet_id          = aws_subnet.nrg_virtualdesktop_dr_firewall["us-east-1a"].id
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-firewall-nrg-virtualdesktop-dr-vpc-firewall"
  })
}
########################
## Create Firewall Interfaces
########################
resource "aws_network_interface" "nrg_virtualdesktop_dr_firewall_interface" {
  subnet_id       = aws_subnet.nrg_virtualdesktop_dr_firewall["us-east-1a"].id
}

resource "aws_network_interface" "nrg_virtualdesktop_dr_dmz_interface" { 
  subnet_id = aws_subnet.nrg_virtualdesktop_dr_dmz["us-east-1a"].id
}

data "aws_network_interface" "nrg_virtualdesktop_dr_firewall_interface" { 
  id = aws_network_interface.nrg_virtualdesktop_dr_dmz_interface.id
}
data  "aws_network_interface" "nrg_virtualdesktop_dr_dmz_interface" { 
  id = aws_network_interface.nrg_virtualdesktop_dr_dmz_interface.id
}
########################
## Create Firewall Route Tables
########################
resource "aws_route_table" "nrg_virtualdesktop_dr_gateway_routetable" {
  vpc_id = aws_vpc.nrg_virtualdesktop_dr_vpc.id
  route {
    cidr_block           = aws_vpc.nrg_virtualdesktop_dr_vpc.cidr_block
    vpc_endpoint_id = tolist(aws_networkfirewall_firewall.nrg_virtualdesktop_dr_firewall.firewall_status[0].sync_states)[0].attachment[0].endpoint_id
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-routetable-nrg-virtualdesktop-dr-gateway-routetable"  
  })    
}
resource "aws_route_table_association" "nrg_virtualdesktop_dr_gateway_association" {
  gateway_id     = aws_internet_gateway.nrg_virtualdesktop_dr_gw.id
  route_table_id = aws_route_table.nrg_virtualdesktop_dr_gateway_routetable.id
}

resource "aws_route_table" "nrg_virtualdesktop_dr_firewall_routetable" {
  vpc_id = aws_vpc.nrg_virtualdesktop_dr_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    gateway_id     = aws_internet_gateway.nrg_virtualdesktop_dr_gw.id
  }  

  tags = merge(local.common_tags, {
   Name = "${local.common_name_prefix}-routetable-nrg-virtualdesktop-dr-firewall-routetable"  
  })  
}

resource "aws_route_table_association" "nrg_virtualdesktop_dr_firewall_association" {
  route_table_id = aws_route_table.nrg_virtualdesktop_dr_firewall_routetable.id
  subnet_id      = aws_subnet.nrg_virtualdesktop_dr_firewall["us-east-1a"].id
}

resource "aws_route_table" "nrg_virtualdesktop_dr_dmz_routetable" {
  vpc_id = aws_vpc.nrg_virtualdesktop_dr_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    vpc_endpoint_id = tolist(aws_networkfirewall_firewall.nrg_virtualdesktop_dr_firewall.firewall_status[0].sync_states)[0].attachment[0].endpoint_id
  }  

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-routetable-nrg-virtualdesktop-dr-dmz-routetable"  
  })  
}

resource "aws_route_table_association" "nrg_virtualdesktop_dr_dmz_association" {
  route_table_id = aws_route_table.nrg_virtualdesktop_dr_dmz_routetable.id
  subnet_id      = aws_subnet.nrg_virtualdesktop_dr_dmz["us-east-1a"].id
}