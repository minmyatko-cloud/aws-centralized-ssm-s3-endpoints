resource "aws_vpc_peering_connection" "vpc_peering_sg" {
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