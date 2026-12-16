resource "aws_subnet" "private_subnet_sg" {
  provider = aws.sg
  for_each = var.vpc_sg

  vpc_id                  = aws_vpc.vpc_sg[each.key].id
  cidr_block              = each.value.subnet_cidr
  availability_zone       = var.availability_zone_sg
  map_public_ip_on_launch = false

  tags = {
    Name  = "private-subnet-${each.key}"
    Owner = var.owner
  }
}

resource "aws_subnet" "private_subnet_jp" {
  provider = aws.jp
  for_each = var.vpc_jp

  vpc_id                  = aws_vpc.vpc_jp[each.key].id
  cidr_block              = each.value.subnet_cidr
  availability_zone       = var.availability_zone_jp
  map_public_ip_on_launch = false

  tags = {
    Name  = "private-subnet-${each.key}"
    Owner = var.owner
  }
}

resource "aws_subnet" "private_subnet_kor" {
  provider = aws.kor
  for_each = var.vpc_kor

  vpc_id                  = aws_vpc.vpc_kor[each.key].id
  cidr_block              = each.value.subnet_cidr
  availability_zone       = var.availability_zone_kor
  map_public_ip_on_launch = false

  tags = {
    Name  = "private-subnet-${each.key}"
    Owner = var.owner
  }
}