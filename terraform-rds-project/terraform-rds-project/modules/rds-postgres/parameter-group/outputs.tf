output "name" {
  description = "Name of the DB parameter group"
  value       = aws_db_parameter_group.this.name
}

output "arn" {
  description = "ARN of the DB parameter group"
  value       = aws_db_parameter_group.this.arn
}

output "id" {
  description = "ID of the DB parameter group"
  value       = aws_db_parameter_group.this.id
}
