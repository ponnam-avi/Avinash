# Outputs
output "vpn_customer_gateway_configuration" {
  description = "XML Configuration for VPN Connection to Customer Gateway"
  value       = aws_vpn_connection.main.customer_gateway_configuration
}

output "vpn_tunnel1_ip_address" {
  description = "External IP Address of the VPN tunnel 1"
  value       = aws_vpn_connection.main.tunnel1_address
}

output "vpn_tunnel1_preshared_key" {
  description = "Preshare key for VPN tunnel 1"
  value       = aws_vpn_connection.main.tunnel1_preshared_key
}

output "vpn_tunnel2_ip_address" {
  description = "External IP Address of the VPN tunnel 2"
  value       = aws_vpn_connection.main.tunnel2_address
}

output "vpn_tunnel2_preshared_key" {
  description = "Preshare key for VPN tunnel 2"
  value       = aws_vpn_connection.main.tunnel2_preshared_key
}
