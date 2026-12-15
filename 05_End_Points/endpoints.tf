resource "aws_vpc_endpoint" "endpoints_sg" {
  for_each = var.endpoints_sg

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[
    var.hub_vpc_sg
  ]

  service_name = "com.amazonaws.${var.aws_region}.${each.value.service_name}"

  vpc_endpoint_type = each.value.endpoint_type

  subnet_ids = [
    data.terraform_remote_state.vpc_sg.outputs.private_subnet_ids[
      var.hub_vpc_sg
    ]
  ]

  security_group_ids = [
    data.terraform_remote_state.security_group.outputs.hub_endpoint_sg_id
  ]

  private_dns_enabled = each.value.private_dns_enabled

  tags = {
    Name  = "vpce-${each.key}-${var.hub_vpc_sg}"
    Owner = var.owner
  }
}