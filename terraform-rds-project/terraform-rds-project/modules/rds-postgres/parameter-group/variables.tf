variable "environment" {
  type        = string
  description = "Environment name, e.g. dev, staging, prod"
}

variable "name" {
  type        = string
  description = "Base name for the parameter group (environment is auto-prefixed)"
  default     = "postgres-params"
}

variable "family" {
  type        = string
  description = "DB parameter group family, e.g. postgres15, postgres16"
}

variable "parameters" {
  type = list(object({
    name         = string
    value        = string
    apply_method = optional(string, "immediate")
  }))
  description = "List of Postgres parameters to override, e.g. [{ name = \"log_min_duration_statement\", value = \"500\" }]"
  default     = []
}

variable "tags" {
  type        = map(string)
  description = "Additional tags to apply"
  default     = {}
}
