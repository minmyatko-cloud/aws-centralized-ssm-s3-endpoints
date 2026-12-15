# inbound rule for hub endpoint security group to allow HTTPS traffic from spoke VPCs

resource "aws_vpc_security_group_ingress_rule" "hub_endpoint_ingress" {
  for_each = var.spoke_vpcs_sg

  security_group_id = aws_security_group.hub_endpoint_sg.id

  cidr_ipv4 = data.terraform_remote_state.vpc_sg.outputs.vpc_cidrs[
    each.value.vpc_name
  ]

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  description = "Allow HTTPS from ${each.key}"

  tags = {
    Name  = "ingress-https-${each.key}"
    Owner = var.owner
  }
}

# Outbound rule for spoke EC2 security groups to allow HTTPS traffic to hub endpoint

resource "aws_vpc_security_group_egress_rule" "spoke_ec2_egress" {
  for_each = var.spoke_vpcs_sg

  security_group_id = aws_security_group.spoke_ec2_sg[
    each.key
  ].id

  cidr_ipv4 = data.terraform_remote_state.vpc_sg.outputs.private_subnet_cidrs[
    var.hub_vpc_sg
  ]

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  description = "Allow HTTPS to Hub interface endpoints"

  tags = {
    Name  = "egress-https-${each.key}"
    Owner = var.owner
  }
}