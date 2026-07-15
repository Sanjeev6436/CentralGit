# WEB SERVER OUTPUTS
output "web_server_public_ip" {
  description = "The public web-facing IP address for the Web-Server"
  value       = aws_instance.Web-Server.public_ip
}

output "web_server_private_ip" {
  description = "The internal private network IP address for the Web-Server"
  value       = aws_instance.Web-Server.private_ip
}

output "web_server_public_dns" {
  description = "The public DNS endpoint hostname string for the Web-Server"
  value       = aws_instance.Web-Server.public_dns
}

# BACKEND SERVER OUTPUTS
output "backend_server_public_ip" {
  description = "The public web-facing IP address for the Backend-Server"
  value       = aws_instance.Backend-Server.public_ip
}

output "backend_server_private_ip" {
  description = "The internal private network IP address for the Backend-Server"
  value       = aws_instance.Backend-Server.private_ip
}

output "backend_server_public_dns" {
  description = "The public DNS endpoint hostname string for the Backend-Server"
  value       = aws_instance.Backend-Server.public_dns
}
