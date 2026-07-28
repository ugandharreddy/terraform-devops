variable "environment" {
  type        = string
  description = "Environment name, e.g. dev, staging, prod"
}

variable "name" {
  type        = string
  description = "Base name for the subnet group (environment is auto-prefixed)"
  default     = "rds-subnet-group"
}

variable "subnet_ids" {
  type        = list(string)
  description = "List of subnet IDs (should span at least 2 AZs) for the DB subnet group"

  validation {
    condition     = length(var.subnet_ids) >= 2
    error_message = "At least 2 subnets in different AZs are required for RDS subnet groups."
  }
}

variable "tags" {
  type        = map(string)
  description = "Additional tags to apply"
  default     = {}
}
