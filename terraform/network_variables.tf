
variable "vpc_cidr" {
  description = "CIDR range for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnets" {
  description = "Subnet configurations"

  type = map(object({
    cidr_block              = string
    availability_zone       = string
    tier                    = string
    map_public_ip_on_launch = bool
  }))
}
