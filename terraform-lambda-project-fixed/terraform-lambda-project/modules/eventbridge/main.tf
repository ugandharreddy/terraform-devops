resource "aws_cloudwatch_event_rule" "schedule" {
  name                = "${var.environment}-${var.rule_name}"
  description         = var.description
  schedule_expression = var.schedule_expression
  state               = var.enabled ? "ENABLED" : "DISABLED"
}

resource "aws_cloudwatch_event_target" "lambda" {
  rule      = aws_cloudwatch_event_rule.schedule.name
  target_id = "${var.environment}-${var.rule_name}-target"
  arn       = var.lambda_arn

  # Optional static JSON payload delivered to the Lambda on each trigger
  input = var.event_input == null ? null : jsonencode(var.event_input)
}

# Required: without this, EventBridge cannot invoke the Lambda function
resource "aws_lambda_permission" "allow_eventbridge" {
  statement_id  = "AllowEventBridgeInvoke-${var.environment}-${var.rule_name}"
  action        = "lambda:InvokeFunction"
  function_name = var.lambda_function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.schedule.arn
}
