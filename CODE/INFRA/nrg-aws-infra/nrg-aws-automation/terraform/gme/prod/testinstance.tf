# resource "aws_instance" "test_instance" {
#   ami                    = "ami-07761f3ae34c4478d" //Amazon Linux 2 Kernel 5.10 AMI 2.0.20240223.0 x86_64 HVM gp2
#   instance_type          = "t2.micro"
#   key_name = "test-gme-prod-firewall-rules"
#   subnet_id              = data.terraform_remote_state.infrastructure_gme.outputs.app_subnets["us-east-1a"]
#   vpc_security_group_ids = [aws_security_group.app_ec2_sg.id]

#   tags =  merge(local.common_tags, {
#         Name = "${local.common_name_prefix}-test-ec2-instance"
#         OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-test-ec2-instance"
#   }) 
# }

# ####################
# # Create App Security Group for EC2
# ####################
# resource "aws_security_group" "app_ec2_sg" {
#   name   = "${local.brand}-app-${local.environment}-ec2-sg"
#   vpc_id = data.terraform_remote_state.infrastructure_gme.outputs.vpc_id


#   dynamic "ingress" {
#     for_each = {
#       http = {
#         port        = 80
#         protocol    = "tcp"
#         description = "Allow HTTP traffic"
#       },
#       https = {
#         port        = 443
#         protocol    = "tcp"
#         description = "Allow HTTPS traffic"
#       },
#       ssh = {
#         port        = 22
#         protocol    = "tcp"
#         description = "Allow SSH traffic"
#       }
#     }

#     content {
#       description = ingress.key
#       from_port   = ingress.value.port
#       to_port     = ingress.value.port
#       protocol    = ingress.value.protocol
#       cidr_blocks = [
#         "10.0.0.0/8"
#       ]
#     }
#   }
#   egress {
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#     from_port   = 0
#     to_port     = 0
#   }

#   tags = merge(local.common_tags, {
#     Name           = "${local.common_name_prefix}-app-ec2-sg"
#     OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-app-ec2-sg"
#   })
# }