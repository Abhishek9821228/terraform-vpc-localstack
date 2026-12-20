variable "bucket_name" {
  description = "Name of the S3 learning bucket"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "Local"
}

variable "project_name" {
  description = "Project name used for resource tagging"
  type        = string
  default     = "Terraform VPC"
}