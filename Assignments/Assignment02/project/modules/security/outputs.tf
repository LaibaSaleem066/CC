output "nginx_sg_id" {
  description = "ID of the Nginx Security Group"
  value       = aws_security_group.nginx_sg.id
}

output "backend_sg_id" {
  description = "ID of the Apache Backend Security Group"
  value       = aws_security_group.backend_sg.id
}
