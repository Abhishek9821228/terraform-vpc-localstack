
output "localstack_account_id" {
  description = "Account ID returned by LocalStack STS"
  value       = data.aws_caller_identity.current.account_id
}

output "caller_arn" {
  description = "ARN returned by LocalStack STS"
  value       = data.aws_caller_identity.current.arn
}

output "vpc_id" {
  description = "ID of the project VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "CIDR of the project VPC"
  value       = aws_vpc.main.cidr_block
}

output "subnet_ids" {
  description = "Subnet IDs mapped by subnet name"

  value = {
    for name, subnet in module.subnets :
    name => subnet.subnet_id
  }
}

output "lambda_security_group_id" {
  description = "Security Group for the Lambda workload"
  value       = aws_security_group.lambda.id
}


output "s3_endpoint_id" {
  description = "S3 Gateway Endpoint ID"
  value       = aws_vpc_endpoint.s3.id
}

output "dynamodb_endpoint_id" {
  description = "DynamoDB Gateway Endpoint ID"
  value       = aws_vpc_endpoint.dynamodb.id
}

output "lambda_function_url" {
  description = "HTTP endpoint for the Lambda function"
  value       = aws_lambda_function_url.app.function_url
}