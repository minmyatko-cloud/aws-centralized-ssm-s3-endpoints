# resource "aws_subnet" "private" {
#   for_each = var.vpc_sg

#   vpc_id                  = aws_vpc.vpc_sg[each.key].id
#   cidr_block              = each.value.subnet_cidr
#   availability_zone       = var.availability_zone
#   map_public_ip_on_launch = false

#   tags = {
#     Name  = "private-subnet-${each.key}"
#     Owner = var.owner
#   }
# }