module "lambda" {
  source            = "../../modules/lambda"
  environment       = var.environment
  function_name     = var.function_name
  # Points directly to the raw code folder directory
  lambda_source_dir = "${path.module}/../../lambda-code/src"
  handler           = var.lambda_handler
  runtime           = var.lambda_runtime
  memory_size       = var.lambda_memory_size
  timeout           = var.lambda_timeout

  environment_variables = {
    ENV = var.environment
  }
}

module "api_gateway" {
  source                = "../../modules/api-gateway"
  environment           = var.environment
  lambda_invoke_arn     = module.lambda.invoke_arn
  lambda_function_name  = module.lambda.function_name
}

module "eventbridge" {
  source               = "../../modules/eventbridge"
  environment           = var.environment
  rule_name             = "lambda-schedule"
  description           = "Scheduled trigger for ${var.function_name}"
  schedule_expression   = var.eventbridge_schedule_expression
  enabled               = var.eventbridge_enabled
  lambda_arn            = module.lambda.lambda_arn
  lambda_function_name  = module.lambda.function_name
}

output "endpoint_url" {
  description = "The root URL pattern to reach your backend endpoints"
  value       = module.api_gateway.api_url
}
output "eventbridge_rule_name" {
  description = "Name of the scheduled EventBridge rule triggering the Lambda"
  value       = module.eventbridge.rule_name
}