# Hub VPC Security Group for centralized interface endpoints

resource "aws_security_group" "hub_endpoint_sg" {
  name        = "sg_endpoint-${var.hub_vpc_sg}"
  description = "Security group for centralized interface endpoints"

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[
    var.hub_vpc_sg
  ]

  tags = {
    Name  = "sg_endpoint-${var.hub_vpc_sg}"
    Owner = var.owner
  }
}

#S Spokes VPC Security Groups for centralized interface endpoints

resource "aws_security_group" "spoke_ec2_sg" {
  for_each = var.spoke_vpcs_sg

  name        = "sg_ec2-${each.key}"
  description = "Security group for private EC2 instances"

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[
    each.value.vpc_name
  ]

  tags = {
    Name  = "sg_ec2-${each.key}"
    Owner = var.owner
  }
}