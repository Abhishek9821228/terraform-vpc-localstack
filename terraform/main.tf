
resource "aws_s3_bucket" "learning_bucket" {
  bucket = var.bucket_name

  tags = merge(local.common_tags, {
    Name = "Terraform Learning Bucket"
  })
}

output "bucket_name" {
  value = aws_s3_bucket.learning_bucket.bucket
}
