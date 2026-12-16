# Private Hosted Zone for SSM Endpoints in Singapore region

resource "aws_route53_zone" "phz_sg" {
  provider = aws.sg
  for_each = var.phz_sg

  name    = each.value.domain_name
  comment = "Singapore Private Hosted Zone for ${each.key}"

  vpc {
    vpc_id     = data.terraform_remote_state.vpcs.outputs.vpc_ids[var.hub_vpc_sg]
    vpc_region = var.aws_region_sg
  }

  lifecycle {
    ignore_changes = [vpc]
  }

  tags = {
    Name  = "phz-${each.key}-sg"
    Owner = var.owner
  }
}

# Associate the Private Hosted Zone with Spoke 01 in Singapore

resource "aws_route53_zone_association" "spoke_01_sg" {
  provider = aws.sg
  for_each = var.phz_sg

  zone_id = aws_route53_zone.phz_sg[each.key].zone_id

  vpc_id = data.terraform_remote_state.vpcs.outputs.vpc_ids["spoke-01-sg"]

  vpc_region = var.aws_region_sg
}

# Associate the Private Hosted Zone with Spoke 02 in Singapore

resource "aws_route53_zone_association" "spoke_02_sg" {
  provider = aws.sg
  for_each = var.phz_sg

  zone_id = aws_route53_zone.phz_sg[each.key].zone_id

  vpc_id = data.terraform_remote_state.vpcs.outputs.vpc_ids["spoke-02-sg"]

  vpc_region = var.aws_region_sg
}

# Create Record SSM Alias

resource "aws_route53_record" "phz_records_sg" {
  provider = aws.sg
  for_each = var.phz_sg

  zone_id = aws_route53_zone.phz_sg[each.key].zone_id

  name = each.value.domain_name
  type = "A"

  alias {
    name = data.terraform_remote_state.endpoints.outputs.endpoint_sg_dns_entries[each.key][0].dns_name

    zone_id = data.terraform_remote_state.endpoints.outputs.endpoint_sg_dns_entries[each.key][0].hosted_zone_id

    evaluate_target_health = false
  }
}