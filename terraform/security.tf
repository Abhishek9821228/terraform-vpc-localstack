
resource "aws_security_group" "lambda" {
  name        = "${local.name_prefix}-lambda-sg"
  description = "Security group for private Lambda workload"

  vpc_id = aws_vpc.main.id

  ingress = []

  # Allow HTTPS to internal VPC services
  egress {
    description = "Allow HTTPS to internal VPC services"

    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  # Allow HTTPS to S3 and DynamoDB through Gateway Endpoints
  egress {
    description = "Allow HTTPS to S3 and DynamoDB"

    from_port = 443
    to_port   = 443
    protocol  = "tcp"

    prefix_list_ids = [
      aws_vpc_endpoint.s3.prefix_list_id,
      aws_vpc_endpoint.dynamodb.prefix_list_id
    ]
  }

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-lambda-sg"
  })
}
