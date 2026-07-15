####################
## Create Internet Gateway
####################

resource "aws_internet_gateway" "ne_retail_prod_igw" {
  vpc_id = aws_vpc.ne_retail_prod_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-ne-retail-prod-vpc-igw"
  })
}

########################
## Create Route Tables
########################

resource "aws_route_table" "ne_retail_prod_gateway_routetable" {
  vpc_id = aws_vpc.ne_retail_prod_vpc.id

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-routetable-ne-retail-prod-gateway-routetable"  
  })    
}

resource "aws_route_table" "ne_retail_prod_public_app_subnet_routetable" {
  vpc_id = aws_vpc.ne_retail_prod_vpc.id
  
  route {
    cidr_block     = "0.0.0.0/0"
    gateway_id     = aws_internet_gateway.ne_retail_prod_igw.id
  }  

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-routetable-ne-retail-prod-public-app-subnet-routetable"  
  })     
}

########################
## Create Route Table Associations
########################
resource "aws_route_table_association" "ne_retail_prod_gateway_association" {
  gateway_id     = aws_internet_gateway.ne_retail_prod_igw.id
  route_table_id = aws_route_table.ne_retail_prod_gateway_routetable.id
}



 resource "aws_route_table_association" "ne_retail_prod_public_app_subnet_association" {
    for_each       = aws_subnet.public_app
    subnet_id      = each.value.id
    route_table_id = aws_route_table.ne_retail_prod_public_app_subnet_routetable.id    
 }
