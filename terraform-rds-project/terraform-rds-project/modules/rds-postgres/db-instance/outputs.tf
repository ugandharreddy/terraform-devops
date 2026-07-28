output "id" {
  description = "RDS instance ID"
  value       = aws_db_instance.this.id
}

output "arn" {
  description = "RDS instance ARN"
  value       = aws_db_instance.this.arn
}

output "endpoint" {
  description = "Connection endpoint in the form address:port"
  value       = aws_db_instance.this.endpoint
}

output "address" {
  description = "Hostname of the RDS instance"
  value       = aws_db_instance.this.address
}

output "port" {
  description = "Port the DB instance is listening on"
  value       = aws_db_instance.this.port
}

output "db_name" {
  description = "Name of the default database"
  value       = aws_db_instance.this.db_name
}

output "master_user_secret_arn" {
  description = "ARN of the AWS-managed master user secret in Secrets Manager (only set when manage_master_password = true)"
  value       = try(aws_db_instance.this.master_user_secret[0].secret_arn, null)
}

output "credentials_secret_arn" {
  description = "ARN of the Terraform-managed credentials secret in Secrets Manager (only set when manage_master_password = false)"
  value       = try(aws_secretsmanager_secret.db_credentials[0].arn, null)
}
