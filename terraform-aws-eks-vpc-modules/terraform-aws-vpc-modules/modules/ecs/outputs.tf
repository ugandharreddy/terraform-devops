output "alb_dns_name" {
  description = "The public URL to reach your Nginx webserver application"
  value       = aws_lb.main.dns_name
}