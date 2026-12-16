# # Create private route tables

# resource "aws_route_table" "private" {
#   for_each = var.vpc_sg

#   vpc_id = aws_vpc.vpc_sg[each.key].id

#   tags = {
#     Name  = "private-rt-${each.key}"
#     Owner = var.owner
#   }
# }


# # Associate private subnets with route tables

# resource "aws_route_table_association" "private" {
#   for_each = var.vpc_sg

#   subnet_id      = aws_subnet.private[each.key].id
#   route_table_id = aws_route_table.private[each.key].id
# }