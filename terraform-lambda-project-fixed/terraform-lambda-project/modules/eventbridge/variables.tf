variable "environment" {
  type = string
}

variable "rule_name" {
  type        = string
  description = "Short name for the rule, e.g. 'lambda-schedule'. Environment is auto-prefixed."
}

variable "description" {
  type    = string
  default = "Scheduled trigger for Lambda function"
}

variable "schedule_expression" {
  type        = string
  description = "EventBridge schedule expression. Examples: 'rate(5 minutes)', 'rate(1 day)', 'cron(0 12 * * ? *)'"
}

variable "enabled" {
  type    = bool
  default = true
}

variable "lambda_arn" {
  type        = string
  description = "ARN of the Lambda function (used as the EventBridge target)"
}

variable "lambda_function_name" {
  type        = string
  description = "Name of the Lambda function (used to scope the invoke permission)"
}

variable "event_input" {
  type        = any
  default     = null
  description = "Optional static JSON object passed to the Lambda on each invocation"
}
