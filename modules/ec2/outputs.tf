output "proxy_public_ips" {
  value = aws_instance.proxy[*].public_ip
}

output "backend_private_ips" {
  value = aws_instance.backend[*].private_ip
}

