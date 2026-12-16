#Singapore
# Create private route tables

resource "aws_route_table" "private_rt_sg" {
  provider = aws.sg
  for_each = var.vpc_sg

  vpc_id = aws_vpc.vpc_sg[each.key].id

  tags = {
    Name  = "private-rt-${each.key}"
    Owner = var.owner
  }
}


# Associate private subnets with route tables

resource "aws_route_table_association" "private_rt_sg" {
  provider = aws.sg
  for_each = var.vpc_sg

  subnet_id      = aws_subnet.private_subnet_sg[each.key].id
  route_table_id = aws_route_table.private_rt_sg[each.key].id
}

#Japan
# Create private route tables

resource "aws_route_table" "private_rt_jp" {
  provider = aws.jp
  for_each = var.vpc_jp

  vpc_id = aws_vpc.vpc_jp[each.key].id

  tags = {
    Name  = "private-rt-${each.key}"
    Owner = var.owner
  }
}


# Associate private subnets with route tables

resource "aws_route_table_association" "private_rt_jp" {
  provider = aws.jp
  for_each = var.vpc_jp

  subnet_id      = aws_subnet.private_subnet_jp[each.key].id
  route_table_id = aws_route_table.private_rt_jp[each.key].id
}

# Korea
# Create private route tables

resource "aws_route_table" "private_rt_kor" {
  provider = aws.kor
  for_each = var.vpc_kor

  vpc_id = aws_vpc.vpc_kor[each.key].id

  tags = {
    Name  = "private-rt-${each.key}"
    Owner = var.owner
  }
}


# Associate private subnets with route tables

resource "aws_route_table_association" "private_rt_kor" {
  provider = aws.kor
  for_each = var.vpc_kor

  subnet_id      = aws_subnet.private_subnet_kor[each.key].id
  route_table_id = aws_route_table.private_rt_kor[each.key].id
}