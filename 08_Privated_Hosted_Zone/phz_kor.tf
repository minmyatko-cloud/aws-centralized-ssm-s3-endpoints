# Private Hosted Zone for SSM Endpoints in Korea region

resource "aws_route53_zone" "phz_kor" {
  provider = aws.sg
  for_each = var.phz_kor

  name    = each.value.domain_name
  comment = "Korea Private Hosted Zone for ${each.key}"

  vpc {
    vpc_id     = data.terraform_remote_state.vpcs.outputs.vpc_ids[var.hub_vpc_kor]
    vpc_region = var.aws_region_kor
  }

  lifecycle {
    ignore_changes = [vpc]
  }

  tags = {
    Name  = "phz-${each.key}-kor"
    Owner = var.owner
  }
}

#Associate Korea Spoke 01
resource "aws_route53_zone_association" "spoke_01_kor" {
  provider = aws.sg
  for_each = var.phz_kor

  zone_id = aws_route53_zone.phz_kor[each.key].zone_id

  vpc_id = data.terraform_remote_state.vpcs.outputs.vpc_ids["spoke-01-kor"]

  vpc_region = var.aws_region_kor
}

#Associate Korea Spoke 02
resource "aws_route53_zone_association" "spoke_02_kor" {
  provider = aws.sg
  for_each = var.phz_kor

  zone_id = aws_route53_zone.phz_kor[each.key].zone_id

  vpc_id = data.terraform_remote_state.vpcs.outputs.vpc_ids["spoke-02-kor"]

  vpc_region = var.aws_region_kor
}

#Create Korea SSM Alias Records

resource "aws_route53_record" "phz_records_kor" {
  provider = aws.sg
  for_each = var.phz_kor

  zone_id = aws_route53_zone.phz_kor[each.key].zone_id

  name = each.value.domain_name
  type = "A"

  alias {
    name = data.terraform_remote_state.endpoints.outputs.endpoint_kor_dns_entries[each.key][0].dns_name

    zone_id = data.terraform_remote_state.endpoints.outputs.endpoint_kor_dns_entries[each.key][0].hosted_zone_id

    evaluate_target_health = false
  }
}