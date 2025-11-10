output "public_target_group_arn" {
  value = aws_lb_target_group.public_tg.arn
}

output "internal_target_group_arn" {
  value = aws_lb_target_group.internal_tg.arn
}

output "public_alb_dns" {
  value = aws_lb.public_alb.dns_name
}

output "internal_alb_dns" {
  value = aws_lb.internal_alb.dns_name
}

