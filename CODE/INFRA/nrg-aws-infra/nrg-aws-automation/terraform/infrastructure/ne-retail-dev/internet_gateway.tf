####################
## Create Internet Gateway
####################

resource "aws_internet_gateway" "ne_retail_dev_igw" {
  vpc_id = aws_vpc.ne_retail_dev_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-ne-retail-dev-vpc-igw"
  })
}

########################
## Create Route Tables
########################

resource "aws_route_table" "ne_retail_dev_gateway_routetable" {
  vpc_id = aws_vpc.ne_retail_dev_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-routetable-ne-retail-dev-gateway-routetable"  
  })    
}

resource "aws_route_table" "ne_retail_dev_public_app_subnet_routetable" {
  vpc_id = aws_vpc.ne_retail_dev_vpc.id
  
  route {
    cidr_block     = "0.0.0.0/0"
    gateway_id     = aws_internet_gateway.ne_retail_dev_igw.id
  }  

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-routetable-ne-retail-dev-public-app-subnet-routetable"  
  })     
}

########################
## Create Route Table Associations
########################
resource "aws_route_table_association" "ne_retail_dev_gateway_association" {
  gateway_id     = aws_internet_gateway.ne_retail_dev_igw.id
  route_table_id = aws_route_table.ne_retail_dev_gateway_routetable.id
}

/*
resource "aws_route_table_association" "ne_retail_dev_public_app_subnet_association_1a" {
   route_table_id = aws_route_table.ne_retail_dev_public_app_subnet_routetable.id
   subnet_id = aws_subnet.public_app["us-east-1a"].id
 }

 resource "aws_route_table_association" "ne_retail_dev_public_app_subnet_association_1b" {
   route_table_id = aws_route_table.ne_retail_dev_public_app_subnet_routetable.id
   subnet_id = aws_subnet.public_app["us-east-1b"].id
 }
*/

 resource "aws_route_table_association" "ne_retail_dev_public_app_subnet_association" {
    for_each       = aws_subnet.public_app
    subnet_id      = each.value.id
    route_table_id = aws_route_table.ne_retail_dev_public_app_subnet_routetable.id    
 }