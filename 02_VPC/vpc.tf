# resource "aws_vpc" "vpc_sg" {
#   for_each = var.vpc_sg

#   cidr_block           = each.value.vpc_cidr
#   enable_dns_support   = true
#   enable_dns_hostnames = true

#   tags = {
#     Name  = "vpc-${each.key}"
#     Owner = var.owner
#   }
# }