output "instance_id" {
  description = "ID of the EC2 instance"
  value = aws_instance.this.id
}

output "instance_ips" {
  description = "ID of the EC2 instance"
  value = aws_instance.this.private_ip
}

output "public_ip" {
  description = "The public IP address of the EC2 instance"
  value = aws_instance.this.public_ip
}