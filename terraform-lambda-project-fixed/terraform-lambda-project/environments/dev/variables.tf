variable "aws_region" { type = string }
variable "environment" { type = string }
variable "function_name" { type = string }
variable "lambda_handler" { type = string }
variable "lambda_runtime" { type = string }
variable "lambda_memory_size" { type = number }
variable "lambda_timeout" { type = number }
variable "eventbridge_schedule_expression" {
  type        = string
  description = "EventBridge schedule expression, e.g. 'rate(5 minutes)' or 'cron(0 12 * * ? *)'"
}

variable "eventbridge_enabled" {
  type    = bool
  default = true
}