# 1. Package the actual Lambda source code directory (lambda-code/src)
data "archive_file" "lambda_zip" {
  type        = "zip"
  source_dir  = var.lambda_source_dir
  output_path = "${path.root}/${var.function_name}.zip"
}

# 2. Build the function with strict dependency routing
resource "aws_lambda_function" "main" {
  filename         = data.archive_file.lambda_zip.output_path
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  function_name    = "${var.environment}-${var.function_name}"
  role             = aws_iam_role.lambda_role.arn
  handler          = var.handler
  runtime          = var.runtime
  memory_size      = var.memory_size
  timeout          = var.timeout

  environment {
    variables = var.environment_variables
  }

  # CRITICAL FIX: Forces Terraform to completely finish writing the zip file to disk
  depends_on = [
    data.archive_file.lambda_zip,
    aws_iam_role_policy_attachment.lambda_logs,
    aws_cloudwatch_log_group.lambda
  ]
}
