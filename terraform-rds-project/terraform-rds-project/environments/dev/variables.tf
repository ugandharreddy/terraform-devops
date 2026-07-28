variable "aws_region" {
  type = string
}

variable "environment" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}

# --- Networking ---

variable "db_subnet_ids" {
  type        = list(string)
  description = "Subnet IDs (2+ AZs) for the DB subnet group"
}

variable "db_vpc_security_group_ids" {
  type        = list(string)
  description = "Security group IDs to attach to the RDS instance"
}

variable "db_publicly_accessible" {
  type    = bool
  default = false
}

# --- Parameter group ---

variable "db_parameter_group_family" {
  type        = string
  description = "e.g. postgres16"
}

variable "db_parameters" {
  type = list(object({
    name         = string
    value        = string
    apply_method = optional(string, "immediate")
  }))
  default = []
}

# --- DB instance ---

variable "db_identifier" {
  type = string
}

variable "db_engine_version" {
  type = string
}

variable "db_instance_class" {
  type = string
}

variable "db_allocated_storage" {
  type    = number
  default = 20
}

variable "db_max_allocated_storage" {
  type    = number
  default = 100
}

variable "db_storage_type" {
  type    = string
  default = "gp3"
}

variable "db_storage_encrypted" {
  type    = bool
  default = true
}

variable "db_name" {
  type = string
}

variable "db_port" {
  type    = number
  default = 5432
}

variable "db_master_username" {
  type    = string
  default = "postgres"
}

variable "db_manage_master_password" {
  type        = bool
  description = "true = AWS-managed password in Secrets Manager, false = Terraform-generated password"
  default     = true
}

variable "db_multi_az" {
  type    = bool
  default = false
}

variable "db_backup_retention_period" {
  type    = number
  default = 7
}

variable "db_backup_window" {
  type    = string
  default = "03:00-04:00"
}

variable "db_maintenance_window" {
  type    = string
  default = "sun:04:30-sun:05:30"
}

variable "db_deletion_protection" {
  type    = bool
  default = false
}

variable "db_skip_final_snapshot" {
  type    = bool
  default = true
}

variable "db_performance_insights_enabled" {
  type    = bool
  default = true
}

variable "db_monitoring_interval" {
  type    = number
  default = 0
}

variable "db_apply_immediately" {
  type    = bool
  default = true
}
