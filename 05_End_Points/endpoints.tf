
# Endpoints for SSM in Singapore, Japan, and Korea Regions

resource "aws_vpc_endpoint" "endpoints_ssm_sg" {
  provider = aws.sg
  for_each = var.endpoints_ssm

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[var.hub_vpc_sg]

  service_name      = "com.amazonaws.${var.aws_region_sg}.${each.value.service_name}"
  vpc_endpoint_type = each.value.endpoint_type

  subnet_ids = [
    data.terraform_remote_state.vpc_sg.outputs.private_subnet_ids[var.hub_vpc_sg]
  ]

  security_group_ids = [
    data.terraform_remote_state.security_group.outputs.hub_ssm_sg_ids[var.hub_vpc_sg]
  ]

  private_dns_enabled = each.value.private_dns_enabled

  tags = {
    Name  = "vpce-${each.key}-${var.hub_vpc_sg}"
    Owner = var.owner
  }
}

# Centralized S3 endpoint in Singapore Region

resource "aws_vpc_endpoint" "endpoints_s3_sg" {
  provider = aws.sg
  for_each = var.endpoints_s3

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[var.hub_vpc_sg]

  service_name      = "com.amazonaws.${var.aws_region_sg}.${each.value.service_name}"
  vpc_endpoint_type = each.value.endpoint_type

  subnet_ids = [
    data.terraform_remote_state.vpc_sg.outputs.private_subnet_ids[var.hub_vpc_sg]
  ]

  security_group_ids = [
    data.terraform_remote_state.security_group.outputs.hub_s3_sg_id
  ]

  private_dns_enabled = each.value.private_dns_enabled

  tags = {
    Name  = "vpce-${each.key}-${var.hub_vpc_sg}"
    Owner = var.owner
  }
}
# Japan Region SSM endpoints

resource "aws_vpc_endpoint" "endpoints_ssm_jp" {
  provider = aws.jp
  for_each = var.endpoints_ssm

  vpc_id = data.terraform_remote_state.vpc_jp.outputs.vpc_ids[var.hub_vpc_jp]

  service_name      = "com.amazonaws.${var.aws_region_jp}.${each.value.service_name}"
  vpc_endpoint_type = each.value.endpoint_type

  subnet_ids = [
    data.terraform_remote_state.vpc_jp.outputs.private_subnet_ids[var.hub_vpc_jp]
  ]

  security_group_ids = [
    data.terraform_remote_state.security_group.outputs.hub_ssm_sg_ids[var.hub_vpc_jp]
  ]

  private_dns_enabled = each.value.private_dns_enabled

  tags = {
    Name  = "vpce-${each.key}-${var.hub_vpc_jp}"
    Owner = var.owner
  }
}

# Korea Region SSM endpoints


resource "aws_vpc_endpoint" "endpoints_ssm_kor" {
  provider = aws.kor
  for_each = var.endpoints_ssm

  vpc_id = data.terraform_remote_state.vpc_kor.outputs.vpc_ids[var.hub_vpc_kor]

  service_name      = "com.amazonaws.${var.aws_region_kor}.${each.value.service_name}"
  vpc_endpoint_type = each.value.endpoint_type

  subnet_ids = [
    data.terraform_remote_state.vpc_kor.outputs.private_subnet_ids[var.hub_vpc_kor]
  ]

  security_group_ids = [
    data.terraform_remote_state.security_group.outputs.hub_ssm_sg_ids[var.hub_vpc_kor]
  ]

  private_dns_enabled = each.value.private_dns_enabled

  tags = {
    Name  = "vpce-${each.key}-${var.hub_vpc_kor}"
    Owner = var.owner
  }
}