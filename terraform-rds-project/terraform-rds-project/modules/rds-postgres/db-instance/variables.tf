variable "environment" {
  type        = string
  description = "Environment name, e.g. dev, staging, prod"
}

variable "identifier" {
  type        = string
  description = "Base identifier for the DB instance (environment is auto-prefixed)"
}

variable "engine_version" {
  type        = string
  description = "Postgres engine version, e.g. '16.4'"
}

variable "instance_class" {
  type        = string
  description = "RDS instance class, e.g. db.t3.micro, db.r6g.large"
}

variable "allocated_storage" {
  type        = number
  description = "Initial allocated storage in GB"
  default     = 20
}

variable "max_allocated_storage" {
  type        = number
  description = "Upper limit (GB) for RDS storage autoscaling. Set equal to allocated_storage to disable autoscaling."
  default     = 100
}

variable "storage_type" {
  type        = string
  description = "Storage type: gp3, gp2, or io1/io2"
  default     = "gp3"
}

variable "storage_encrypted" {
  type    = bool
  default = true
}

variable "kms_key_id" {
  type        = string
  description = "KMS key ARN for storage encryption. Leave null to use the default aws/rds key."
  default     = null
}

variable "db_name" {
  type        = string
  description = "Name of the default database created on the instance"
}

variable "port" {
  type    = number
  default = 5432
}

variable "master_username" {
  type        = string
  description = "Master username for the DB instance"
  default     = "postgres"
}

variable "manage_master_password" {
  type        = bool
  description = "If true, let AWS manage the master password in Secrets Manager automatically. If false, Terraform generates a password and stores it in its own Secrets Manager secret."
  default     = true
}

variable "secret_recovery_window_in_days" {
  type        = number
  description = "Recovery window for the Terraform-managed credentials secret (only used when manage_master_password = false)"
  default     = 7
}

variable "db_subnet_group_name" {
  type        = string
  description = "Name of the DB subnet group (from the subnet-group module)"
}

variable "vpc_security_group_ids" {
  type        = list(string)
  description = "List of VPC security group IDs to associate with the instance"
}

variable "publicly_accessible" {
  type    = bool
  default = false
}

variable "multi_az" {
  type        = bool
  description = "Enable Multi-AZ deployment for high availability"
  default     = false
}

variable "parameter_group_name" {
  type        = string
  description = "Name of the DB parameter group (from the parameter-group module)"
}

variable "backup_retention_period" {
  type        = number
  description = "Number of days to retain automated backups. 0 disables automated backups."
  default     = 7
}

variable "backup_window" {
  type        = string
  description = "Preferred backup window, e.g. '03:00-04:00' (UTC)"
  default     = "03:00-04:00"
}

variable "maintenance_window" {
  type        = string
  description = "Preferred maintenance window, e.g. 'sun:04:30-sun:05:30' (UTC)"
  default     = "sun:04:30-sun:05:30"
}

variable "deletion_protection" {
  type    = bool
  default = true
}

variable "skip_final_snapshot" {
  type        = bool
  description = "If true, no final snapshot is taken on destroy. Should be false for prod."
  default     = false
}

variable "enabled_cloudwatch_logs_exports" {
  type        = list(string)
  description = "Log types to export to CloudWatch, e.g. [\"postgresql\", \"upgrade\"]"
  default     = ["postgresql", "upgrade"]
}

variable "performance_insights_enabled" {
  type    = bool
  default = true
}

variable "monitoring_interval" {
  type        = number
  description = "Enhanced Monitoring interval in seconds (0, 1, 5, 10, 15, 30, 60). 0 disables it."
  default     = 0
}

variable "apply_immediately" {
  type        = bool
  description = "Apply changes immediately instead of during the next maintenance window. Use false for prod to avoid unplanned downtime."
  default     = false
}

variable "tags" {
  type        = map(string)
  description = "Additional tags to apply"
  default     = {}
}
