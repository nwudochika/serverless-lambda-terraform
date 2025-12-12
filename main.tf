# IAM role for Lambda execution
data "aws_iam_policy_document" "assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "lambda_function_role" {
  name               = "lambda_execution_role"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
}

# Package the Lambda function code
data "archive_file" "zip" {
  type        = "zip"
  source_file = "lambda_function.py"
  output_path = "lambda_function.py.zip"
}

# Lambda function
resource "aws_lambda_function" "Fidelis" {
  filename         = data.archive_file.zip.output_path
  function_name    = var.function_name
  role             = aws_iam_role.lambda_function_role.arn
  architectures    = ["x86_64"]
  package_type     = "Zip"
  handler          = "lambda_function.lambda_handler"
  source_code_hash = data.archive_file.zip.output_base64sha256

  runtime = var.runtime

  tags = {
    Environment = "dev"
    Application = "project"
  }
}
