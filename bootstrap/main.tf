resource "aws_s3_bucket" "terraform_state" {
  bucket = "tf-vpc-state-20261213"

  tags = {
    Name        = "Terraform Remote State"
    Environment = "Local"
    Purpose     = "Terraform Backend"
  }
}

resource "aws_s3_bucket_versioning" "terraform_state" {
  bucket = aws_s3_bucket.terraform_state.id

  versioning_configuration {
    status = "Enabled"
  }
}

output "state_bucket_name" {
  value = aws_s3_bucket.terraform_state.bucket
}