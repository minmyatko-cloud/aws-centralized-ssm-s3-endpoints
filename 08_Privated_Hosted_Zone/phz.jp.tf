# Private Hosted Zone for SSM Endpoints in Japan region

resource "aws_route53_zone" "phz_jp" {
  provider = aws.sg
  for_each = var.phz_jp

  name    = each.value.domain_name
  comment = "Japan Private Hosted Zone for ${each.key}"

  vpc {
    vpc_id     = data.terraform_remote_state.vpcs.outputs.vpc_ids[var.hub_vpc_jp]
    vpc_region = var.aws_region_jp
  }

  lifecycle {
    ignore_changes = [vpc]
  }

  tags = {
    Name  = "phz-${each.key}-jp"
    Owner = var.owner
  }
}

# Associate Japan Spoke 01

resource "aws_route53_zone_association" "spoke_01_jp" {
  provider = aws.sg
  for_each = var.phz_jp

  zone_id = aws_route53_zone.phz_jp[each.key].zone_id

  vpc_id = data.terraform_remote_state.vpcs.outputs.vpc_ids["spoke-01-jp"]

  vpc_region = var.aws_region_jp
}

# Associate Japan Spoke 02

resource "aws_route53_zone_association" "spoke_02_jp" {
  provider = aws.sg
  for_each = var.phz_jp

  zone_id = aws_route53_zone.phz_jp[each.key].zone_id

  vpc_id = data.terraform_remote_state.vpcs.outputs.vpc_ids["spoke-02-jp"]

  vpc_region = var.aws_region_jp
}

# Create Japan SSM Alias Records

resource "aws_route53_record" "phz_records_jp" {
  provider = aws.sg
  for_each = var.phz_jp

  zone_id = aws_route53_zone.phz_jp[each.key].zone_id

  name = each.value.domain_name
  type = "A"

  alias {
    name = data.terraform_remote_state.endpoints.outputs.endpoint_jp_dns_entries[each.key][0].dns_name

    zone_id = data.terraform_remote_state.endpoints.outputs.endpoint_jp_dns_entries[each.key][0].hosted_zone_id

    evaluate_target_health = false
  }
}