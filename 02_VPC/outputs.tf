# VPC IDs

output "vpc_ids" {
  description = "Hub and Spoke VPC IDs"

  value = {
    hub-sg      = aws_vpc.vpc_sg["hub-sg"].id
    spoke-01-sg = aws_vpc.vpc_sg["spoke-01-sg"].id
    spoke-02-sg = aws_vpc.vpc_sg["spoke-02-sg"].id

    hub-jp      = aws_vpc.vpc_jp["hub-jp"].id
    spoke-01-jp = aws_vpc.vpc_jp["spoke-01-jp"].id
    spoke-02-jp = aws_vpc.vpc_jp["spoke-02-jp"].id

    hub-kor      = aws_vpc.vpc_kor["hub-kor"].id
    spoke-01-kor = aws_vpc.vpc_kor["spoke-01-kor"].id
    spoke-02-kor = aws_vpc.vpc_kor["spoke-02-kor"].id
  }
}


# VPC CIDRs

output "vpc_cidrs" {
  description = "Hub and Spoke VPC CIDRs"

  value = {
    hub-sg      = aws_vpc.vpc_sg["hub-sg"].cidr_block
    spoke-01-sg = aws_vpc.vpc_sg["spoke-01-sg"].cidr_block
    spoke-02-sg = aws_vpc.vpc_sg["spoke-02-sg"].cidr_block

    hub-jp      = aws_vpc.vpc_jp["hub-jp"].cidr_block
    spoke-01-jp = aws_vpc.vpc_jp["spoke-01-jp"].cidr_block
    spoke-02-jp = aws_vpc.vpc_jp["spoke-02-jp"].cidr_block

    hub-kor      = aws_vpc.vpc_kor["hub-kor"].cidr_block
    spoke-01-kor = aws_vpc.vpc_kor["spoke-01-kor"].cidr_block
    spoke-02-kor = aws_vpc.vpc_kor["spoke-02-kor"].cidr_block
  }
}


# Private subnet IDs

output "private_subnet_ids" {
  description = "Private subnet IDs"

  value = {
    hub-sg      = aws_subnet.private_subnet_sg["hub-sg"].id
    spoke-01-sg = aws_subnet.private_subnet_sg["spoke-01-sg"].id
    spoke-02-sg = aws_subnet.private_subnet_sg["spoke-02-sg"].id

    hub-jp      = aws_subnet.private_subnet_jp["hub-jp"].id
    spoke-01-jp = aws_subnet.private_subnet_jp["spoke-01-jp"].id
    spoke-02-jp = aws_subnet.private_subnet_jp["spoke-02-jp"].id

    hub-kor      = aws_subnet.private_subnet_kor["hub-kor"].id
    spoke-01-kor = aws_subnet.private_subnet_kor["spoke-01-kor"].id
    spoke-02-kor = aws_subnet.private_subnet_kor["spoke-02-kor"].id

  }
}


# Private subnet CIDRs

output "private_subnet_cidrs" {
  description = "Private subnet CIDRs"

  value = {
    hub-sg      = aws_subnet.private_subnet_sg["hub-sg"].cidr_block
    spoke-01-sg = aws_subnet.private_subnet_sg["spoke-01-sg"].cidr_block
    spoke-02-sg = aws_subnet.private_subnet_sg["spoke-02-sg"].cidr_block

    hub-jp      = aws_subnet.private_subnet_jp["hub-jp"].cidr_block
    spoke-01-jp = aws_subnet.private_subnet_jp["spoke-01-jp"].cidr_block
    spoke-02-jp = aws_subnet.private_subnet_jp["spoke-02-jp"].cidr_block

    hub-kor      = aws_subnet.private_subnet_kor["hub-kor"].cidr_block
    spoke-01-kor = aws_subnet.private_subnet_kor["spoke-01-kor"].cidr_block
    spoke-02-kor = aws_subnet.private_subnet_kor["spoke-02-kor"].cidr_block
  }
}


# Private route table IDs

output "private_route_table_ids" {
  description = "Private route table IDs"

  value = {
    hub-sg      = aws_route_table.private_rt_sg["hub-sg"].id
    spoke-01-sg = aws_route_table.private_rt_sg["spoke-01-sg"].id
    spoke-02-sg = aws_route_table.private_rt_sg["spoke-02-sg"].id

    hub-jp      = aws_route_table.private_rt_jp["hub-jp"].id
    spoke-01-jp = aws_route_table.private_rt_jp["spoke-01-jp"].id
    spoke-02-jp = aws_route_table.private_rt_jp["spoke-02-jp"].id

    hub-kor      = aws_route_table.private_rt_kor["hub-kor"].id
    spoke-01-kor = aws_route_table.private_rt_kor["spoke-01-kor"].id
    spoke-02-kor = aws_route_table.private_rt_kor["spoke-02-kor"].id
  }
}


# AWS Region

# AWS Regions

output "aws_regions" {
  description = "AWS deployment regions"

  value = {
    sg  = var.aws_region_sg
    jp  = var.aws_region_jp
    kor = var.aws_region_kor
  }
}