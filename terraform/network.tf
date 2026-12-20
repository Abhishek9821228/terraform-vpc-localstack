
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-vpc"
  })
}

module "subnets" {
  source   = "./modules/subnet"
  for_each = var.subnets

  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value.cidr_block
  availability_zone       = each.value.availability_zone
  name                    = each.key
  tier                    = each.value.tier
  map_public_ip_on_launch = each.value.map_public_ip_on_launch

  tags = local.common_tags
}
