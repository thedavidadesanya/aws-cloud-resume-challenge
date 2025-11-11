# ==================================
# DynamoDB Table
# ==================================
resource "aws_dynamodb_table" "views" {
  name         = "cloudresume-production-tf"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }

  tags = {
    Name = "cloudresume-views-tf"
  }
}

# ==================================
# IAM Role for Lambda
# ==================================
resource "aws_iam_role" "iam_for_lambda" {
  name = "cloudresume-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

# ==================================
# IAM Policy for DynamoDB + CloudWatch
# ==================================
resource "aws_iam_role_policy" "lambda_policy" {
  name = "cloudresume-lambda-policy"
  role = aws_iam_role.iam_for_lambda.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "dynamodb:GetItem",
          "dynamodb:PutItem",
          "dynamodb:UpdateItem"
        ],
        Resource = aws_dynamodb_table.views.arn
      },
      {
        Effect = "Allow",
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ],
        Resource = "*"
      }
    ]
  })
}

# ==================================
# Package Lambda
# ==================================
data "archive_file" "zip" {
  type        = "zip"
  source_dir  = "${path.module}/lambda"
  output_path = "${path.module}/packedlambda.zip"
}

# ==================================
# Lambda Function
# ==================================
resource "aws_lambda_function" "myfunc" {
  filename         = data.archive_file.zip.output_path
  source_code_hash = data.archive_file.zip.output_base64sha256
  function_name    = "cloudresume-lambda"
  role             = aws_iam_role.iam_for_lambda.arn
  handler          = "func.lambda_handler"
  runtime          = "python3.13"

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.views.name
    }
  }

  depends_on = [
    aws_iam_role_policy.lambda_policy
  ]
}

# ==================================
# Lambda Function URL (Public Endpoint)
# ==================================
resource "aws_lambda_function_url" "function_url" {
  function_name      = aws_lambda_function.myfunc.arn
  authorization_type = "NONE"

  cors {
    allow_origins = [
      "https://resume.adesanyadavid.com"
    ]
    allow_methods = ["GET"]
  }
}

# ==================================
# Outputs
# ==================================
output "lambda_function_url" {
  value = aws_lambda_function_url.function_url.function_url
}
