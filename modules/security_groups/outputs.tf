output "alb_public_sg_id" {
  value = aws_security_group.alb_public.id
}

output "alb_internal_sg_id" {
  value = aws_security_group.alb_internal.id
}

output "proxy_sg_id" {
  value = aws_security_group.proxy.id
}

output "backend_sg_id" {
  value = aws_security_group.backend.id
}

