aws_region         = "us-east-1"
environment        = "dev"
function_name      = "attrahealthcare-service"
lambda_runtime     = "nodejs20.x"
lambda_handler     = "index.handler" 
lambda_memory_size = 128
lambda_timeout     = 15

# Runs every 5 minutes by default - adjust as needed
eventbridge_schedule_expression = "rate(5 minutes)"
eventbridge_enabled             = true