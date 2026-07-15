resource "aws_instance" "this" {
    ami = var.ami_id
    instance_type = var.instance_type
    key_name = var.key_name
    subnet_id = var.subnet_id
    vpc_security_group_ids = var.vpc_security_group_ids
    user_data = var.user_data
    associate_public_ip_address = var.associate_public_ip_address

    tags = merge(var.tags, {
      Name = var.name 
    })
}
