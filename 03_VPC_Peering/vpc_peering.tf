# VPC Peering Connections in Singapore

resource "aws_vpc_peering_connection" "vpc_peering_sg" {

  provider = aws.sg
  for_each = var.vpc_peering_sg

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[
    each.value.requester_vpc
  ]

  peer_vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[
    each.value.accepter_vpc
  ]

  auto_accept = true

  tags = {
    Name  = "pcx-${each.key}"
    Owner = var.owner
  }
}

# VPC Peering Connections in Japan

resource "aws_vpc_peering_connection" "vpc_peering_jp" {

  provider = aws.jp
  for_each = var.vpc_peering_jp

  vpc_id = data.terraform_remote_state.vpc_jp.outputs.vpc_ids[each.value.requester_vpc]

  peer_vpc_id = data.terraform_remote_state.vpc_jp.outputs.vpc_ids[
    each.value.accepter_vpc
  ]

  auto_accept = true

  tags = {
    Name  = "pcx-${each.key}"
    Owner = var.owner
  }
}

# VPC Peering Connections in Korea

resource "aws_vpc_peering_connection" "vpc_peering_kor" {

  provider = aws.kor

  for_each = var.vpc_peering_kor

  vpc_id = data.terraform_remote_state.vpc_kor.outputs.vpc_ids[each.value.requester_vpc]

  peer_vpc_id = data.terraform_remote_state.vpc_kor.outputs.vpc_ids[each.value.accepter_vpc]

  auto_accept = true

  tags = {
    Name  = "pcx-${each.key}"
    Owner = var.owner
  }
}

# VPC Peering Connections from Hub-Singapore to Spoke-Japan


resource "aws_vpc_peering_connection" "vpc_peering_sg_jp" {
  provider = aws.sg
  for_each = var.vpc_peering_sg_jp

  vpc_id      = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[each.value.requester_vpc]
  peer_vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[each.value.accepter_vpc]

  peer_region = var.aws_region_jp
  auto_accept = false

  tags = {
    Name  = "pcx-${each.key}"
    Owner = var.owner
  }
}

# Japan Spokes — Accepter

resource "aws_vpc_peering_connection_accepter" "vpc_peering_sg_jp" {
  provider = aws.jp
  for_each = var.vpc_peering_sg_jp

  vpc_peering_connection_id = aws_vpc_peering_connection.vpc_peering_sg_jp[each.key].id
  auto_accept               = true

  tags = {
    Name  = "pcx-${each.key}"
    Owner = var.owner
  }
}


# VPC Peering Connections from Hub-Singapore to Spoke-Korea

# Singapore Hub to Korea Spokes — Requester

resource "aws_vpc_peering_connection" "vpc_peering_sg_kor" {
  provider = aws.sg
  for_each = var.vpc_peering_sg_kor

  vpc_id      = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[each.value.requester_vpc]
  peer_vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[each.value.accepter_vpc]

  peer_region = var.aws_region_kor
  auto_accept = false

  tags = {
    Name  = "pcx-${each.key}"
    Owner = var.owner
  }
}

# Korea Spokes — Accepter

resource "aws_vpc_peering_connection_accepter" "vpc_peering_sg_kor" {
  provider = aws.kor
  for_each = var.vpc_peering_sg_kor

  vpc_peering_connection_id = aws_vpc_peering_connection.vpc_peering_sg_kor[each.key].id
  auto_accept               = true

  tags = {
    Name  = "pcx-${each.key}"
    Owner = var.owner
  }
}