# Singapore SSM Endpoints Security Group in Hub VPC

resource "aws_security_group" "hub_ssm_sg" {
  provider = aws.sg

  name        = "sg_ssm_hub_sg"
  description = "Security group for Singapore SSM endpoints"

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[var.hub_vpc_sg]

  tags = {
    Name  = "sg_ssm_hub_sg"
    Owner = var.owner
  }
}

# Rules "Allow HTTPS from Singapore Spokes"

resource "aws_vpc_security_group_ingress_rule" "hub_ssm_ingress_sg" {
  provider = aws.sg
  for_each = var.spoke_vpcs_sg

  security_group_id = aws_security_group.hub_ssm_sg.id

  cidr_ipv4 = data.terraform_remote_state.vpc_sg.outputs.vpc_cidrs[each.value.vpc_name]

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  description = "Allow HTTPS from ${each.key}"

  tags = {
    Name  = "ingress-ssm-${each.key}"
    Owner = var.owner
  }
}

# Centralized S3 Endpoint Security Group in Hub VPC in Singapore

resource "aws_security_group" "hub_s3_sg" {
  provider = aws.sg

  name        = "sg_s3_hub_sg"
  description = "Security group for centralized S3 endpoint"

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[var.hub_vpc_sg]

  tags = {
    Name  = "sg_s3_hub_sg"
    Owner = var.owner
  }
}

# Allow HTTPS from all six Spokes

resource "aws_vpc_security_group_ingress_rule" "hub_s3_ingress_sg" {
  provider = aws.sg

  for_each = merge(
    var.spoke_vpcs_sg,
    var.spoke_vpcs_jp,
    var.spoke_vpcs_kor
  )

  security_group_id = aws_security_group.hub_s3_sg.id

  cidr_ipv4 = data.terraform_remote_state.vpc_sg.outputs.vpc_cidrs[each.value.vpc_name]

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  description = "Allow S3 HTTPS from ${each.key}"

  tags = {
    Name  = "ingress-s3-${each.key}"
    Owner = var.owner
  }
}

# Japan SSM Endpoints Security Group in Hub VPC

resource "aws_security_group" "hub_ssm_jp" {
  provider = aws.jp

  name        = "sg_ssm_hub_jp"
  description = "Security group for Japan SSM endpoints"

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[var.hub_vpc_jp]

  tags = {
    Name  = "sg_ssm_hub_jp"
    Owner = var.owner
  }
}

# Allow HTTPS from Japan Spokes

resource "aws_vpc_security_group_ingress_rule" "hub_ssm_ingress_jp" {
  provider = aws.jp
  for_each = var.spoke_vpcs_jp

  security_group_id = aws_security_group.hub_ssm_jp.id

  cidr_ipv4 = data.terraform_remote_state.vpc_sg.outputs.vpc_cidrs[each.value.vpc_name]

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  description = "Allow HTTPS from ${each.key}"

  tags = {
    Name  = "ingress-ssm-${each.key}"
    Owner = var.owner
  }
}

# Korea SSM Endpoints Security Group in Hub VPC


resource "aws_security_group" "hub_ssm_kor" {
  provider = aws.kor

  name        = "sg_ssm_hub_kor"
  description = "Security group for Korea SSM endpoints"

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[var.hub_vpc_kor]

  tags = {
    Name  = "sg_ssm_hub_kor"
    Owner = var.owner
  }
}

# Allow HTTPS from Korea Spokes

resource "aws_vpc_security_group_ingress_rule" "hub_ssm_ingress_kor" {
  provider = aws.kor
  for_each = var.spoke_vpcs_kor

  security_group_id = aws_security_group.hub_ssm_kor.id

  cidr_ipv4 = data.terraform_remote_state.vpc_sg.outputs.vpc_cidrs[each.value.vpc_name]

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  description = "Allow HTTPS from ${each.key}"

  tags = {
    Name  = "ingress-ssm-${each.key}"
    Owner = var.owner
  }
}

# Singapore Spoke EC2(Instances) Security Groups

resource "aws_security_group" "spoke_ec2_sg" {
  provider = aws.sg
  for_each = var.spoke_vpcs_sg

  name        = "sg_ec2_${each.key}"
  description = "Security group for Singapore private EC2"

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[each.value.vpc_name]

  tags = {
    Name  = "sg_ec2_${each.key}"
    Owner = var.owner
  }
}

# Allow HTTPS to Singapore Hub SSM and S3 endpoints

resource "aws_vpc_security_group_egress_rule" "spoke_ec2_egress_sg" {
  provider = aws.sg
  for_each = var.spoke_vpcs_sg

  security_group_id = aws_security_group.spoke_ec2_sg[each.key].id

  cidr_ipv4 = data.terraform_remote_state.vpc_sg.outputs.private_subnet_cidrs[var.hub_vpc_sg]

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  description = "Allow HTTPS to Singapore Hub endpoints"

  tags = {
    Name  = "egress-https-${each.key}"
    Owner = var.owner
  }
}

# Japan Spoke EC2(Instances) Security Groups

resource "aws_security_group" "spoke_ec2_jp" {
  provider = aws.jp
  for_each = var.spoke_vpcs_jp

  name        = "sg_ec2_${each.key}"
  description = "Security group for Japan private EC2"

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[each.value.vpc_name]

  tags = {
    Name  = "sg_ec2_${each.key}"
    Owner = var.owner
  }
}

# Allow HTTPS to Japan Hub SSM endpoints

resource "aws_vpc_security_group_egress_rule" "spoke_ec2_egress_ssm_jp" {
  provider = aws.jp
  for_each = var.spoke_vpcs_jp

  security_group_id = aws_security_group.spoke_ec2_jp[each.key].id

  cidr_ipv4 = data.terraform_remote_state.vpc_sg.outputs.private_subnet_cidrs[var.hub_vpc_jp]

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  description = "Allow HTTPS to Japan Hub SSM endpoints"

  tags = {
    Name  = "egress-ssm-${each.key}"
    Owner = var.owner
  }
}

# Allow HTTPS to Singapore Hub S3 endpoint

resource "aws_vpc_security_group_egress_rule" "spoke_ec2_egress_s3_jp" {
  provider = aws.jp
  for_each = var.spoke_vpcs_jp

  security_group_id = aws_security_group.spoke_ec2_jp[each.key].id

  cidr_ipv4 = data.terraform_remote_state.vpc_sg.outputs.private_subnet_cidrs[var.hub_vpc_sg]

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  description = "Allow HTTPS to Singapore Hub S3 endpoint"

  tags = {
    Name  = "egress-s3-${each.key}"
    Owner = var.owner
  }
}

# Korea Spoke EC2(Instances) Security Groups

resource "aws_security_group" "spoke_ec2_kor" {
  provider = aws.kor
  for_each = var.spoke_vpcs_kor

  name        = "sg_ec2_${each.key}"
  description = "Security group for Korea private EC2"

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[each.value.vpc_name]

  tags = {
    Name  = "sg_ec2_${each.key}"
    Owner = var.owner
  }
}

# Allow HTTPS to Korea Hub SSM endpoints

resource "aws_vpc_security_group_egress_rule" "spoke_ec2_egress_ssm_kor" {
  provider = aws.kor
  for_each = var.spoke_vpcs_kor

  security_group_id = aws_security_group.spoke_ec2_kor[each.key].id

  cidr_ipv4 = data.terraform_remote_state.vpc_sg.outputs.private_subnet_cidrs[var.hub_vpc_kor]

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  description = "Allow HTTPS to Korea Hub SSM endpoints"

  tags = {
    Name  = "egress-ssm-${each.key}"
    Owner = var.owner
  }
}

# Allow HTTPS to Singapore Hub S3 endpoint

resource "aws_vpc_security_group_egress_rule" "spoke_ec2_egress_s3_kor" {
  provider = aws.kor
  for_each = var.spoke_vpcs_kor

  security_group_id = aws_security_group.spoke_ec2_kor[each.key].id

  cidr_ipv4 = data.terraform_remote_state.vpc_sg.outputs.private_subnet_cidrs[var.hub_vpc_sg]

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  description = "Allow HTTPS to Singapore Hub S3 endpoint"

  tags = {
    Name  = "egress-s3-${each.key}"
    Owner = var.owner
  }
}