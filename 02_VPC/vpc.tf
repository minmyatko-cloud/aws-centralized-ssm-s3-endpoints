resource "aws_vpc" "vpc_sg" {
  provider = aws.sg
  for_each = var.vpc_sg

  cidr_block           = each.value.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name  = "vpc-${each.key}"
    Owner = var.owner
  }
}

resource "aws_vpc" "vpc_jp" {
  provider = aws.jp
  for_each = var.vpc_jp

  cidr_block           = each.value.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name  = "vpc-${each.key}"
    Owner = var.owner
  }
}

resource "aws_vpc" "vpc_kor" {
  provider = aws.kor
  for_each = var.vpc_kor

  cidr_block           = each.value.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name  = "vpc-${each.key}"
    Owner = var.owner
  }
}




