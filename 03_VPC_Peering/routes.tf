
# Route from Hub to Spoke VPCs in Singapore

resource "aws_route" "hub_to_spoke_sg" {
  provider = aws.sg
  for_each = var.vpc_peering_sg

  route_table_id = data.terraform_remote_state.vpc_sg.outputs.private_route_table_ids[
    each.value.requester_vpc
  ]

  destination_cidr_block = data.terraform_remote_state.vpc_sg.outputs.vpc_cidrs[
    each.value.accepter_vpc
  ]

  vpc_peering_connection_id = aws_vpc_peering_connection.vpc_peering_sg[
    each.key
  ].id
}

# route from Spoke to Hub VPCs in Singapore

resource "aws_route" "spoke_to_hub_sg" {
  provider = aws.sg
  for_each = var.vpc_peering_sg

  route_table_id = data.terraform_remote_state.vpc_sg.outputs.private_route_table_ids[
    each.value.accepter_vpc
  ]

  destination_cidr_block = data.terraform_remote_state.vpc_sg.outputs.vpc_cidrs[
    each.value.requester_vpc
  ]

  vpc_peering_connection_id = aws_vpc_peering_connection.vpc_peering_sg[
    each.key
  ].id
}

# route from Hub to Spoke VPCs in Japan

resource "aws_route" "hub_to_spoke_jp" {
  provider = aws.jp
  for_each = var.vpc_peering_jp

  route_table_id = data.terraform_remote_state.vpc_jp.outputs.private_route_table_ids[
    each.value.requester_vpc
  ]

  destination_cidr_block = data.terraform_remote_state.vpc_jp.outputs.vpc_cidrs[
    each.value.accepter_vpc
  ]

  vpc_peering_connection_id = aws_vpc_peering_connection.vpc_peering_jp[
    each.key
  ].id
}

# route from Spoke to Hub VPCs in Japan

resource "aws_route" "spoke_to_hub_jp" {
  provider = aws.jp
  for_each = var.vpc_peering_jp

  route_table_id = data.terraform_remote_state.vpc_jp.outputs.private_route_table_ids[
    each.value.accepter_vpc
  ]

  destination_cidr_block = data.terraform_remote_state.vpc_jp.outputs.vpc_cidrs[
    each.value.requester_vpc
  ]

  vpc_peering_connection_id = aws_vpc_peering_connection.vpc_peering_jp[
    each.key
  ].id
}

# route from Hub to Spoke VPCs in Korea

resource "aws_route" "hub_to_spoke_kor" {
  provider = aws.kor
  for_each = var.vpc_peering_kor

  route_table_id = data.terraform_remote_state.vpc_kor.outputs.private_route_table_ids[
    each.value.requester_vpc
  ]

  destination_cidr_block = data.terraform_remote_state.vpc_kor.outputs.vpc_cidrs[
    each.value.accepter_vpc
  ]

  vpc_peering_connection_id = aws_vpc_peering_connection.vpc_peering_kor[
    each.key
  ].id
}

# route from Spoke to Hub VPCs in Korea

resource "aws_route" "spoke_to_hub_kor" {
  provider = aws.kor
  for_each = var.vpc_peering_kor

  route_table_id = data.terraform_remote_state.vpc_kor.outputs.private_route_table_ids[
    each.value.accepter_vpc
  ]

  destination_cidr_block = data.terraform_remote_state.vpc_kor.outputs.vpc_cidrs[
    each.value.requester_vpc
  ]

  vpc_peering_connection_id = aws_vpc_peering_connection.vpc_peering_kor[
    each.key
  ].id
}

# route from Singapore Hub to Japan Spokes

resource "aws_route" "hub_sg_to_spoke_jp" {
  provider = aws.sg
  for_each = var.vpc_peering_sg_jp

  route_table_id = data.terraform_remote_state.vpc_sg.outputs.private_route_table_ids[each.value.requester_vpc]

  destination_cidr_block = data.terraform_remote_state.vpc_sg.outputs.vpc_cidrs[each.value.accepter_vpc]

  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.vpc_peering_sg_jp[each.key].id
}

# route from Japan Spokes to Singapore Hub

resource "aws_route" "spoke_jp_to_hub_sg" {
  provider = aws.jp
  for_each = var.vpc_peering_sg_jp

  route_table_id = data.terraform_remote_state.vpc_sg.outputs.private_route_table_ids[each.value.accepter_vpc]

  destination_cidr_block = data.terraform_remote_state.vpc_sg.outputs.vpc_cidrs[each.value.requester_vpc]

  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.vpc_peering_sg_jp[each.key].id
}

# route from Singapore Hub to Korea Spokes

resource "aws_route" "hub_sg_to_spoke_kor" {
  provider = aws.sg
  for_each = var.vpc_peering_sg_kor

  route_table_id = data.terraform_remote_state.vpc_sg.outputs.private_route_table_ids[each.value.requester_vpc]

  destination_cidr_block = data.terraform_remote_state.vpc_sg.outputs.vpc_cidrs[each.value.accepter_vpc]

  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.vpc_peering_sg_kor[each.key].id
}

# route from Korea Spokes to Singapore Hub

resource "aws_route" "spoke_kor_to_hub_sg" {
  provider = aws.kor
  for_each = var.vpc_peering_sg_kor

  route_table_id = data.terraform_remote_state.vpc_sg.outputs.private_route_table_ids[each.value.accepter_vpc]

  destination_cidr_block = data.terraform_remote_state.vpc_sg.outputs.vpc_cidrs[each.value.requester_vpc]

  vpc_peering_connection_id = aws_vpc_peering_connection_accepter.vpc_peering_sg_kor[each.key].id
}