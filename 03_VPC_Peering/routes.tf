
# route from Hub to Spoke VPCs

resource "aws_route" "hub_to_spoke" {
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

# route from Spoke to Hub VPCs

resource "aws_route" "spoke_to_hub" {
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