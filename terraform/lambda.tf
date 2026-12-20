resource "aws_iam_role" "lambda_exec" {
  name = "${local.name_prefix}-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Service = "lambda.amazonaws.com"
      }

      Action = "sts:AssumeRole"
    }]
  })

  tags = local.common_tags
}


resource "aws_iam_role_policy_attachment" "lambda_vpc_access" {
  role = aws_iam_role.lambda_exec.name

  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
}


resource "aws_lambda_function" "app" {
  function_name = "${local.name_prefix}-app"

  role = aws_iam_role.lambda_exec.arn

  runtime = "python3.12"
  handler = "handler.lambda_handler"

  filename = "${path.module}/../lambda/function.zip"

  source_code_hash = filebase64sha256(
    "${path.module}/../lambda/function.zip"
  )

  timeout     = 10
  memory_size = 128

  vpc_config {
    subnet_ids = [
      module.subnets["private-a"].subnet_id,
      module.subnets["private-b"].subnet_id
    ]

    security_group_ids = [
      aws_security_group.lambda.id
    ]
  }

  depends_on = [
    aws_iam_role_policy_attachment.lambda_vpc_access
  ]

  tags = local.common_tags
}

resource "aws_lambda_function_url" "app" {
  function_name      = aws_lambda_function.app.function_name
  authorization_type = "NONE"
}