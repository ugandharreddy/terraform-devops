output "name" {
  description = "Name of the DB subnet group"
  value       = aws_db_subnet_group.this.name
}

output "arn" {
  description = "ARN of the DB subnet group"
  value       = aws_db_subnet_group.this.arn
}

output "id" {
  description = "ID of the DB subnet group"
  value       = aws_db_subnet_group.this.id
}
